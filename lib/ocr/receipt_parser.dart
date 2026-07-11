// =============================================================
// Island Budget - Receipt OCR Parsing Logic
// FINAL - Vision OCR, Deterministic, Safe-by-Design
//
// PURPOSE:
// Extract ONLY:
//  - Merchant Name
//  - Transaction Date
//  - Total Amount
//
// GUARANTEES:
//  - No categorization
//  - No silent wrong auto-saves
//  - Cash / Change / Tender NEVER selected as total
//  - Manual review forced when ambiguous
//
// =============================================================

import 'dart:math';

class ParsedReceipt {
  final String merchantName;
  final double? totalAmount;
  final DateTime? transactionDate;
  final double totalConfidence;
  final String rawText;

  const ParsedReceipt({
    required this.merchantName,
    required this.totalAmount,
    required this.transactionDate,
    required this.totalConfidence,
    required this.rawText,
  });

  bool get isAutoSavable =>
      totalAmount != null && totalConfidence >= 0.85;
}

class ReceiptRegex {
  static final amount = RegExp(
    r'(?<!\d)(\d{1,3}(?:,\d{3})*(?:\.\d{2})|\d+(?:\.\d{2}))(?!\d)',
  );
  static final totalLabel = RegExp(
    r'\b(total|total to pay|amount due|grand total)\b',
    caseSensitive: false,
  );
  static final hardExclude = RegExp(
    r'\b(cash|change|tendered|received|paid)\b',
    caseSensitive: false,
  );
  static final nonTotal = RegExp(
    r'\b(subtotal|tax|vat|tip|gratuity)\b',
    caseSensitive: false,
  );
  static final phone = RegExp(
    r'(\+?\d[\d\-\s\(\)]{7,}\d)',
  );
  static final date = RegExp(
    r'(\d{1,2}[\/\-]\d{1,2}[\/\-]\d{2,4})|'
    r'(\d{4}[\/\-]\d{1,2}[\/\-]\d{1,2})|'
    r'((jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec)\w*\s+\d{1,2},?\s+\d{2,4})',
    caseSensitive: false,
  );
  static final merchantSuffix = RegExp(
    r'\b(ltd|limited|inc|corp|company|co)\b\.?',
    caseSensitive: false,
  );
}

class ReceiptNormalizer {
  static List<String> normalizeLines(String raw) {
    return raw
        .replaceAll('\r', '\n')
        .replaceAll(RegExp(r'[ \t]+'), ' ')
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();
  }
}

class ReceiptParser {
  static const double autoSaveThreshold = 0.85;

  ParsedReceipt parse(String rawText) {
    final lines = ReceiptNormalizer.normalizeLines(rawText);
    final merchant = _extractMerchant(lines);
    final date = _extractDate(lines);
    final total = _extractTotal(lines);

    return ParsedReceipt(
      merchantName: merchant,
      transactionDate: date,
      totalAmount: total.amount,
      totalConfidence: total.confidence,
      rawText: rawText,
    );
  }

  String _extractMerchant(List<String> lines) {
    final candidates = <String>[];
    final preferredCandidates = <String>[];
    final businessKeywords = RegExp(
      r'\b(store|market|mart|shop|convenience|supermarket)\b',
      caseSensitive: false,
    );
    final datePattern = RegExp(r'\d{1,4}[\/\-]\d{1,2}', caseSensitive: false);
    final timePattern = RegExp(r'\b\d{1,2}:\d{2}\b', caseSensitive: false);
    final amPmPattern = RegExp(r'\b(am|pm)\b', caseSensitive: false);
    final metadataPattern = RegExp(
      r'\b(receipt|sales|vat|store:|workstation|cashier)\b',
      caseSensitive: false,
    );

    for (final line in lines.take(7)) {
      if (ReceiptRegex.phone.hasMatch(line)) continue;
      if (line.trim().isEmpty) continue;
      if (RegExp(r'^\d').hasMatch(line.trim())) continue;
      if (datePattern.hasMatch(line)) continue;
      if (timePattern.hasMatch(line) || amPmPattern.hasMatch(line)) continue;
      if (metadataPattern.hasMatch(line)) continue;
      if (!RegExp(r'[A-Za-z]').hasMatch(line)) continue;

      final cleaned =
          line.replaceAll(ReceiptRegex.merchantSuffix, '').trim();
      if (cleaned.length < 3) continue;

      candidates.add(cleaned);
      if (businessKeywords.hasMatch(cleaned)) {
        preferredCandidates.add(cleaned);
      }
    }

    final pool = preferredCandidates.isNotEmpty ? preferredCandidates : candidates;
    if (pool.isEmpty) return 'UNKNOWN MERCHANT';

    String best = pool.first;
    int bestAlphaLength =
        best.replaceAll(RegExp(r'[^A-Za-z]'), '').length;
    for (final candidate in pool.skip(1)) {
      final alphaLength =
          candidate.replaceAll(RegExp(r'[^A-Za-z]'), '').length;
      if (alphaLength > bestAlphaLength) {
        best = candidate;
        bestAlphaLength = alphaLength;
      }
    }

    return best.toUpperCase();
  }

  _AmountResult _extractTotal(List<String> lines) {
    final candidates = <_Candidate>[];
    final n = lines.length;
    var totalLabelSeen = false;
    var inSummaryBlock = false;

    final quantityPattern = RegExp(r'\d+\s*@', caseSensitive: false);
    final unitPricingPattern =
        RegExp(r'(\/lb|\/kg|\beach\b)', caseSensitive: false);

    // Summary block must start ONLY on explicit labels (with colon)
    final summaryStartPattern =
        RegExp(r'\b(subtotal|tax|vat)\s*:', caseSensitive: false);

    for (int i = 0; i < n; i++) {
      final line = lines[i];

      // Stop evaluating amounts after TOTAL line
      if (totalLabelSeen) break;

      final hasTotalLabel = ReceiptRegex.totalLabel.hasMatch(line);

      // Activate summary block only on real summary labels
      if (!inSummaryBlock && summaryStartPattern.hasMatch(line)) {
        inSummaryBlock = true;
      }

      // Hard exclusions
      if (ReceiptRegex.hardExclude.hasMatch(line)) continue;
      if (quantityPattern.hasMatch(line)) continue;
      if (unitPricingPattern.hasMatch(line)) continue;

      // Amounts before summary block are ignored unless explicitly TOTAL
      if (!inSummaryBlock && !hasTotalLabel) continue;

      final matches = ReceiptRegex.amount.allMatches(line);
      if (matches.length > 1) continue;

      for (final m in matches) {
        final value =
            double.tryParse(m.group(0)!.replaceAll(',', ''));
        if (value == null || value < 1) continue;

        double score = 0.10;
        if (i > n * 0.6) score += 0.30;
        if (hasTotalLabel) score += 0.40;
        if (ReceiptRegex.nonTotal.hasMatch(line)) score -= 0.20;

        candidates.add(_Candidate(value, score));
      }

      if (hasTotalLabel) {
        totalLabelSeen = true;
      }
    }

    if (candidates.isEmpty) {
      if (!totalLabelSeen && !inSummaryBlock) {
        final startIndex = (n * 0.75).floor();
        double? largestAmount;
        for (int i = startIndex; i < n; i++) {
          final line = lines[i];
          if (ReceiptRegex.hardExclude.hasMatch(line)) continue;
          if (quantityPattern.hasMatch(line)) continue;
          if (unitPricingPattern.hasMatch(line)) continue;
          final matches = ReceiptRegex.amount.allMatches(line);
          if (matches.length != 1) continue;
          final value =
              double.tryParse(matches.first.group(0)!.replaceAll(',', ''));
          if (value == null || value < 1) continue;
          if (largestAmount == null || value > largestAmount) {
            largestAmount = value;
          }
        }
        if (largestAmount != null) {
          return _AmountResult(largestAmount, 0.75);
        }
      }
      return _AmountResult(null, 0.0);
    }

    candidates.sort((a, b) {
      if ((b.score - a.score).abs() < 0.10) {
        return b.amount.compareTo(a.amount);
      }
      return b.score.compareTo(a.score);
    });

    if (candidates.length > 1) {
      final a = candidates[0];
      final b = candidates[1];

      if ((a.score - b.score).abs() < 0.08 &&
          (a.amount - b.amount).abs() > 0.01) {
        return _AmountResult(a.amount, 0.80);
      }
    }

    final best = candidates.first;
    return _AmountResult(best.amount, min(best.score, 1.0));
  }

  DateTime? _extractDate(List<String> lines) {
    final now = DateTime.now();
    int? normalizeYear(int? year) {
      if (year == null) return null;
      if (year >= 100) return year;
      return year >= 70 ? 1900 + year : 2000 + year;
    }

    DateTime? buildDate(int year, int month, int day) {
      final date = DateTime(year, month, day);
      if (date.year != year || date.month != month || date.day != day) {
        return null;
      }
      return date;
    }

    for (final line in lines.take(12)) {
      final match = ReceiptRegex.date.firstMatch(line);
      if (match == null) continue;
      final raw = match.group(0)!.trim();
      DateTime? parsed;

      if (RegExp(r'[A-Za-z]').hasMatch(raw)) {
        final normalized = raw.replaceAll(',', '').toLowerCase();
        final parts = normalized.split(RegExp(r'\s+'));
        if (parts.length >= 3) {
          const months = {
            'jan': 1,
            'feb': 2,
            'mar': 3,
            'apr': 4,
            'may': 5,
            'jun': 6,
            'jul': 7,
            'aug': 8,
            'sep': 9,
            'oct': 10,
            'nov': 11,
            'dec': 12,
          };
          final monthKey = parts[0].substring(0, 3);
          final month = months[monthKey];
          final day = int.tryParse(parts[1]);
          final year = normalizeYear(int.tryParse(parts[2]));
          if (month != null && day != null && year != null) {
            parsed = buildDate(year, month, day);
          }
        }
      } else {
        final parts = raw.split(RegExp(r'[\/\-]'));
        if (parts.length >= 3) {
          final a = int.tryParse(parts[0]);
          final b = int.tryParse(parts[1]);
          final c = int.tryParse(parts[2]);
          if (a != null && b != null && c != null) {
            int year;
            int month;
            int day;
            if (parts[0].length == 4) {
              year = a;
              month = b;
              day = c;
            } else if (a > 12 && b <= 12) {
              day = a;
              month = b;
              year = c;
            } else if (b > 12 && a <= 12) {
              month = a;
              day = b;
              year = c;
            } else {
              month = a;
              day = b;
              year = c;
            }
            final normalizedYear = normalizeYear(year);
            if (normalizedYear != null) {
              parsed = buildDate(normalizedYear, month, day);
            }
          }
        }
      }

      if (parsed != null) {
        final normalized = DateTime(parsed.year, parsed.month, parsed.day);
        if (!normalized.isAfter(DateTime(now.year, now.month, now.day))) {
          return normalized;
        }
      }
    }
    return null;
  }
}

class _Candidate {
  final double amount;
  final double score;
  _Candidate(this.amount, this.score);
}

class _AmountResult {
  final double? amount;
  final double confidence;
  _AmountResult(this.amount, this.confidence);
}
