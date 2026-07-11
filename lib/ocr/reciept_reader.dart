import 'package:intl/intl.dart';
import 'package:spender/util/enums/app_enums.dart';

@Deprecated('Use lib/ocr/receipt_parser.dart instead.')
class ReceiptParser {
  // Comprehensive currency patterns
  static final List<Map<String, dynamic>> currencyPatterns = [
    // Major currencies
    {'symbol': r'\$', 'code': 'USD', 'name': 'US Dollar'},
    {'symbol': r'€', 'code': 'EUR', 'name': 'Euro'},
    {'symbol': r'£', 'code': 'GBP', 'name': 'British Pound'},
    {'symbol': r'¥', 'code': 'JPY', 'name': 'Japanese Yen'},
    {'symbol': r'₹', 'code': 'INR', 'name': 'Indian Rupee'},
    {'symbol': r'₨|Rs\.?', 'code': 'PKR', 'name': 'Pakistani Rupee'},
    {'symbol': r'R\$', 'code': 'BRL', 'name': 'Brazilian Real'},
    {'symbol': r'₽', 'code': 'RUB', 'name': 'Russian Ruble'},
    {'symbol': r'¢', 'code': 'CENT', 'name': 'Cent'},

    // Asian currencies
    {'symbol': r'₩', 'code': 'KRW', 'name': 'South Korean Won'},
    {'symbol': r'฿', 'code': 'THB', 'name': 'Thai Baht'},
    {'symbol': r'₫', 'code': 'VND', 'name': 'Vietnamese Dong'},
    {'symbol': r'Rp', 'code': 'IDR', 'name': 'Indonesian Rupiah'},
    {'symbol': r'RM', 'code': 'MYR', 'name': 'Malaysian Ringgit'},
    {'symbol': r'S\$', 'code': 'SGD', 'name': 'Singapore Dollar'},
    {'symbol': r'HK\$', 'code': 'HKD', 'name': 'Hong Kong Dollar'},
    {'symbol': r'NT\$', 'code': 'TWD', 'name': 'Taiwan Dollar'},
    {'symbol': r'₱', 'code': 'PHP', 'name': 'Philippine Peso'},

    // Middle Eastern currencies
    {'symbol': r'ر\.س|SAR', 'code': 'SAR', 'name': 'Saudi Riyal'},
    {'symbol': r'د\.إ|AED', 'code': 'AED', 'name': 'UAE Dirham'},
    {'symbol': r'ر\.ع|OMR', 'code': 'OMR', 'name': 'Omani Rial'},
    {'symbol': r'د\.ك|KWD', 'code': 'KWD', 'name': 'Kuwaiti Dinar'},
    {'symbol': r'ر\.ق|QAR', 'code': 'QAR', 'name': 'Qatari Riyal'},

    // Other currencies
    {'symbol': r'CHF|Fr\.?', 'code': 'CHF', 'name': 'Swiss Franc'},
    {'symbol': r'kr', 'code': 'SEK', 'name': 'Swedish Krona'},
    {'symbol': r'C\$', 'code': 'CAD', 'name': 'Canadian Dollar'},
    {'symbol': r'A\$', 'code': 'AUD', 'name': 'Australian Dollar'},
    {'symbol': r'NZ\$', 'code': 'NZD', 'name': 'New Zealand Dollar'},
    {'symbol': r'R', 'code': 'ZAR', 'name': 'South African Rand'},
    {'symbol': r'₪', 'code': 'ILS', 'name': 'Israeli Shekel'},
    {'symbol': r'zł', 'code': 'PLN', 'name': 'Polish Zloty'},
    {'symbol': r'Kč', 'code': 'CZK', 'name': 'Czech Koruna'},
    {'symbol': r'Ft', 'code': 'HUF', 'name': 'Hungarian Forint'},
  ];

  // Date format patterns
  static final List<String> dateFormats = [
    "MM/dd/yyyy",
    "dd/MM/yyyy",
    "yyyy-MM-dd",
    "yyyy/MM/dd",
    "MMM dd, yyyy",
    "dd MMM yyyy",
    "MMMM dd, yyyy",
    "dd MMMM yyyy",
    "dd-MM-yyyy",
    "MM-dd-yyyy",
    "dd.MM.yyyy",
    "MM.dd.yyyy",
    "yyyyMMdd",
    "ddMMyyyy",
    "d/M/yyyy",
    "M/d/yyyy",
  ];

  // Receipt field patterns
  static final Map<String, List<String>> fieldKeywords = {
    'total': [
      'total',
      'grand total',
      'amount due',
      'balance due',
      'total amount',
      'net amount',
      'amount payable',
      'total price',
      'sum',
      'grand sum'
    ],
    'subtotal': ['subtotal', 'sub total', 'sub-total', 'amount'],
    'tax': ['tax', 'vat', 'gst', 'sales tax', 'service tax'],
    'merchant': ['merchant', 'store', 'shop', 'vendor', 'from', 'seller'],
    'date': ['date', 'time', 'dated', 'transaction date', 'purchase date'],
    'invoice': ['invoice', 'receipt', 'bill', 'order', 'transaction'],
    'tip': ['tip', 'gratuity', 'service charge'],
    'discount': ['discount', 'coupon', 'promo', 'savings'],
  };

  static final RegExp _excludedAmountLine =
      RegExp(r'\b(cash|change|tendered|paid)\b', caseSensitive: false);

  static ParsedReceipt parseReceipt(String rawText) {
    final lines = _normalizedLines(rawText);

    final merchantName = _parseMerchant(lines);
    final transactionDate = _parseDate(lines);
    final totalResult = _parseTotal(lines);
    final currency = _parseCurrency(rawText);
    final invoiceNumber = _parseInvoiceNumber(rawText);
    final items = _parseItems(rawText);
    final taxAmount = _parseTax(rawText);
    final subtotal = _parseSubtotal(rawText);
    final category = _detectCategory(rawText, merchantName, items);

    return ParsedReceipt(
      merchantName: merchantName,
      totalAmount: totalResult.amount,
      transactionDate: transactionDate,
      totalConfidence: totalResult.confidence,
      rawText: rawText,
      currency: currency,
      invoiceNumber: invoiceNumber,
      items: items,
      taxAmount: taxAmount,
      subtotal: subtotal,
      category: category,
      conflictDetected: totalResult.conflictDetected,
    );
  }

  static List<String> _normalizedLines(String rawText) {
    return rawText
        .replaceAll('\r', '\n')
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
  }

  static _TotalParseResult _parseTotal(List<String> lines) {
    if (lines.isEmpty) {
      return const _TotalParseResult(
        amount: null,
        confidence: 0.0,
        conflictDetected: false,
      );
    }

    final candidates = <_AmountCandidate>[];
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      if (_excludedAmountLine.hasMatch(line)) {
        continue;
      }
      final amounts = _extractAmountsFromLine(line);
      if (amounts.isEmpty) continue;
      for (final amount in amounts) {
        if (amount <= 0) continue;
        candidates.add(
          _AmountCandidate(
            amount: amount,
            lineIndex: i,
            line: line,
            hasTotalKeyword: _containsAny(line, fieldKeywords['total']!),
            hasSubtotalKeyword: _containsAny(line, fieldKeywords['subtotal']!),
            hasTaxKeyword: _containsAny(line, fieldKeywords['tax']!),
            hasTipKeyword: _containsAny(line, fieldKeywords['tip']!),
            hasDiscountKeyword: _containsAny(line, fieldKeywords['discount']!),
          ),
        );
      }
    }

    if (candidates.isEmpty) {
      return const _TotalParseResult(
        amount: null,
        confidence: 0.0,
        conflictDetected: false,
      );
    }

    final maxAmount = candidates
        .map((candidate) => candidate.amount)
        .reduce((value, element) => value > element ? value : element);

    for (final candidate in candidates) {
      candidate.score = _scoreCandidate(
        candidate,
        maxAmount: maxAmount,
        totalLines: lines.length,
      );
    }

    candidates.sort((a, b) => b.score.compareTo(a.score));
    final top = candidates.first;
    var confidence = top.score;

    final conflictDetected = _detectTotalConflict(candidates);
    if (conflictDetected) {
      confidence = (confidence * 0.7).clamp(0.0, 1.0);
    }

    return _TotalParseResult(
      amount: top.amount,
      confidence: confidence,
      conflictDetected: conflictDetected,
    );
  }

  // Scoring is deterministic: keyword proximity + bottom bias + largest-amount bias.
  static double _scoreCandidate(
    _AmountCandidate candidate, {
    required double maxAmount,
    required int totalLines,
  }) {
    var score = 0.0;

    if (candidate.hasTotalKeyword) {
      score += 0.55;
    }
    if (candidate.hasSubtotalKeyword) {
      score -= 0.35;
    }
    if (candidate.hasTaxKeyword) {
      score -= 0.25;
    }
    if (candidate.hasTipKeyword) {
      score -= 0.2;
    }
    if (candidate.hasDiscountKeyword) {
      score -= 0.2;
    }

    final bottomBias =
        totalLines <= 1 ? 1.0 : candidate.lineIndex / (totalLines - 1);
    score += 0.2 * bottomBias;

    final largestBias = maxAmount <= 0 ? 0.0 : candidate.amount / maxAmount;
    score += 0.2 * largestBias;

    if (_lineHasCurrencySymbol(candidate.line)) {
      score += 0.05;
    }

    return score.clamp(0.0, 1.0);
  }

  static bool _detectTotalConflict(List<_AmountCandidate> candidates) {
    if (candidates.length < 2) return false;

    final top = candidates[0];
    final second = candidates[1];
    final scoreDelta = (top.score - second.score).abs();
    final amountDelta = (top.amount - second.amount).abs();

    if (scoreDelta < 0.1 && amountDelta > 0.01) {
      return true;
    }

    for (final candidate in candidates.skip(1)) {
      if (candidate.hasTotalKeyword &&
          (candidate.amount - top.amount).abs() > 0.01) {
        return true;
      }
    }

    return false;
  }

  static List<double> _extractAmountsFromLine(String line) {
    final currencySymbols =
        currencyPatterns.map((c) => c['symbol'] as String).join('|');

    final patterns = [
      RegExp(
        r'(?:' +
            currencySymbols +
            r')\s*(\d{1,3}(?:[,.\s]\d{3})*(?:[.,]\d{1,2})?)',
        caseSensitive: false,
      ),
      RegExp(
        r'(\d{1,3}(?:[,.\s]\d{3})*(?:[.,]\d{1,2})?)\s*(?:' +
            currencySymbols +
            r')',
        caseSensitive: false,
      ),
      RegExp(r'\b(\d{1,3}(?:[,.\s]\d{3})*(?:[.,]\d{1,2})?)\b'),
    ];

    final results = <double>[];
    for (final pattern in patterns) {
      for (final match in pattern.allMatches(line)) {
        final amountStr = match
            .group(1)!
            .replaceAll(',', '')
            .replaceAll(' ', '')
            .replaceAll(RegExp(r'\.(?=\d{3})'), '');
        final amount = double.tryParse(amountStr);
        if (amount != null && amount > 0) {
          results.add(amount);
        }
      }
    }

    return results;
  }

  static double? _extractAmountFromLine(String line) {
    final amounts = _extractAmountsFromLine(line);
    return amounts.isEmpty ? null : amounts.first;
  }

  static bool _lineHasCurrencySymbol(String line) {
    for (final currency in currencyPatterns) {
      final pattern =
          RegExp(currency['symbol'] as String, caseSensitive: false);
      if (pattern.hasMatch(line)) {
        return true;
      }
    }
    return false;
  }

  static String? _parseCurrency(String text) {
    for (final currency in currencyPatterns) {
      final pattern =
          RegExp(currency['symbol'] as String, caseSensitive: false);
      if (pattern.hasMatch(text)) {
        return currency['code'] as String;
      }
    }

    final codes = currencyPatterns.map((c) => c['code'] as String).join('|');
    final codePattern = RegExp(r'\b(' + codes + r')\b', caseSensitive: false);
    final match = codePattern.firstMatch(text);

    return match?.group(1)?.toUpperCase();
  }

  static DateTime? _parseDate(List<String> lines) {
    for (final keyword in fieldKeywords['date']!) {
      for (final line in lines) {
        if (line.toLowerCase().contains(keyword)) {
          final date = _extractDateFromLine(line);
          if (date != null) return date;
        }
      }
    }

    for (final line in lines) {
      final date = _extractDateFromLine(line);
      if (date != null) return date;
    }

    return null;
  }

  static DateTime? _extractDateFromLine(String line) {
    for (final format in dateFormats) {
      final patterns = [
        RegExp(r'\d{1,4}[\/\-\.]\d{1,2}[\/\-\.]\d{2,4}'),
        RegExp(r'[A-Za-z]{3,9}\s+\d{1,2},?\s+\d{4}'),
        RegExp(r'\d{1,2}\s+[A-Za-z]{3,9}\s+\d{4}'),
      ];

      for (final pattern in patterns) {
        final match = pattern.firstMatch(line);
        if (match != null) {
          try {
            return DateFormat(format).parse(match.group(0)!);
          } catch (_) {
            continue;
          }
        }
      }
    }
    return null;
  }

  static String? _parseMerchant(List<String> lines) {
    if (lines.isEmpty) return null;

    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.length > 2 && !_isLikelyNotMerchant(trimmed)) {
        return trimmed;
      }
    }

    return lines.first.trim();
  }

  static bool _isLikelyNotMerchant(String line) {
    final lower = line.toLowerCase();
    return lower.contains(RegExp(r'\d{2}[\/\-\.]\d{2}')) ||
        lower.contains(RegExp(r'invoice|receipt|bill|#')) ||
        _extractAmountFromLine(line) != null;
  }

  static String? _parseInvoiceNumber(String text) {
    final patterns = [
      RegExp(
          r'(?:invoice|receipt|bill|order|transaction|ref)[\s#:]+([A-Z0-9\-]+)',
          caseSensitive: false),
      RegExp(r'#\s*([A-Z0-9\-]+)', caseSensitive: false),
    ];

    for (final pattern in patterns) {
      final match = pattern.firstMatch(text);
      if (match != null) return match.group(1);
    }

    return null;
  }

  static List<ReceiptItem> _parseItems(String text) {
    final items = <ReceiptItem>[];
    final lines = text.split('\n');

    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.isEmpty) continue;

      final amount = _extractAmountFromLine(trimmed);
      if (amount != null && amount > 0) {
        final nameEndIndex = trimmed.indexOf(RegExp(r'\d'));
        if (nameEndIndex > 0) {
          final name = trimmed.substring(0, nameEndIndex).trim();
          if (name.length > 2) {
            items.add(ReceiptItem(name: name, price: amount));
          }
        }
      }
    }

    return items;
  }

  // Smart category detection based on merchant name and items
  static CategoryEnum _detectCategory(
      String text, String? merchant, List<ReceiptItem> items) {
    final lowerMerchant = merchant?.toLowerCase() ?? '';
    final itemNames = items.map((i) => i.name.toLowerCase()).join(' ');

    // Food & Dining
    if (_containsAny(lowerMerchant, [
      'restaurant',
      'cafe',
      'coffee',
      'starbucks',
      'dunkin',
      'bistro',
      'grill',
      'diner',
      'eatery',
      'kitchen'
    ])) {
      if (_containsAny(lowerMerchant,
          ['coffee', 'starbucks', 'dunkin', 'cafe', 'espresso'])) {
        return CategoryEnum.coffeeShops;
      }
      return CategoryEnum.restaurants;
    }
    if (_containsAny(lowerMerchant, [
      'mcdonald',
      'burger',
      'kfc',
      'subway',
      'pizza',
      'domino',
      'taco',
      'wendy',
      'fast food'
    ])) {
      return CategoryEnum.fastFood;
    }
    if (_containsAny(lowerMerchant, [
      'uber eats',
      'doordash',
      'grubhub',
      'delivery',
      'foodpanda',
      'zomato',
      'swiggy'
    ])) {
      return CategoryEnum.delivery;
    }
    if (_containsAny(lowerMerchant, [
      'grocery',
      'supermarket',
      'walmart',
      'target',
      'costco',
      'safeway',
      'kroger',
      'whole foods',
      'market',
      'mart'
    ])) {
      return CategoryEnum.groceries;
    }

    // Transportation
    if (_containsAny(lowerMerchant, [
      'shell',
      'exxon',
      'chevron',
      'bp',
      'mobil',
      'gas station',
      'petrol',
      'fuel'
    ])) {
      return CategoryEnum.gasFuel;
    }
    if (_containsAny(lowerMerchant,
        ['uber', 'lyft', 'taxi', 'cab', 'careem', 'bolt', 'grab'])) {
      return CategoryEnum.taxiBusRideshare;
    }
    if (_containsAny(lowerMerchant, ['parking', 'park', 'garage'])) {
      return CategoryEnum.parking;
    }

    // Shopping
    if (_containsAny(lowerMerchant, [
      'amazon',
      'ebay',
      'aliexpress',
      'etsy',
      'online shop',
      'e-commerce'
    ])) {
      return CategoryEnum.onlineShopping;
    }
    if (_containsAny(lowerMerchant, [
      'nike',
      'adidas',
      'zara',
      'h&m',
      'gap',
      'uniqlo',
      'fashion',
      'clothing',
      'apparel'
    ])) {
      return CategoryEnum.clothing;
    }
    if (_containsAny(lowerMerchant, [
      'apple store',
      'best buy',
      'electronics',
      'computer',
      'laptop',
      'phone store'
    ])) {
      return CategoryEnum.electronics;
    }
    if (_containsAny(lowerMerchant,
        ['sephora', 'ulta', 'salon', 'spa', 'beauty', 'cosmetic', 'makeup'])) {
      return CategoryEnum.beautyPersonalCare;
    }

    // Health & Wellness
    if (_containsAny(lowerMerchant, [
      'cvs',
      'walgreens',
      'pharmacy',
      'drug store',
      'chemist',
      'medical store'
    ])) {
      return CategoryEnum.pharmacy;
    }
    if (_containsAny(lowerMerchant,
        ['hospital', 'clinic', 'doctor', 'physician', 'medical'])) {
      return CategoryEnum.doctor;
    }
    if (_containsAny(lowerMerchant, ['dental', 'dentist', 'orthodont'])) {
      return CategoryEnum.dental;
    }
    if (_containsAny(lowerMerchant,
        ['gym', 'fitness', 'planet fitness', '24 hour', 'crossfit', 'yoga'])) {
      return CategoryEnum.gymFitness;
    }

    // Entertainment
    if (_containsAny(
        lowerMerchant, ['cinema', 'theater', 'amc', 'regal', 'movie'])) {
      return CategoryEnum.movies;
    }
    if (_containsAny(lowerMerchant,
        ['steam', 'playstation', 'xbox', 'nintendo', 'gaming'])) {
      return CategoryEnum.gaming;
    }

    // Bills & Subscriptions
    if (_containsAny(lowerMerchant, [
      'netflix',
      'hulu',
      'disney',
      'hbo',
      'prime video',
      'spotify',
      'apple music',
      'youtube premium'
    ])) {
      return CategoryEnum.streamingServices;
    }
    if (_containsAny(lowerMerchant,
        ['at&t', 'verizon', 't-mobile', 'sprint', 'phone bill', 'mobile'])) {
      return CategoryEnum.phone;
    }
    if (_containsAny(lowerMerchant,
        ['dropbox', 'google drive', 'icloud', 'onedrive', 'cloud storage'])) {
      return CategoryEnum.cloudStorage;
    }

    // Utilities
    if (_containsAny(
        lowerMerchant, ['electric', 'power', 'energy', 'utility'])) {
      return CategoryEnum.electricity;
    }
    if (_containsAny(lowerMerchant, ['water', 'sewer'])) {
      return CategoryEnum.waterSewer;
    }
    if (_containsAny(lowerMerchant,
        ['internet', 'comcast', 'spectrum', 'xfinity', 'broadband', 'wifi'])) {
      return CategoryEnum.internet;
    }

    // Travel
    if (_containsAny(
        lowerMerchant, ['airline', 'airways', 'flight', 'airport'])) {
      return CategoryEnum.flights;
    }
    if (_containsAny(lowerMerchant,
        ['hotel', 'marriott', 'hilton', 'holiday inn', 'inn', 'resort'])) {
      return CategoryEnum.hotels;
    }
    if (_containsAny(
        lowerMerchant, ['hertz', 'enterprise', 'car rental', 'rent a car'])) {
      return CategoryEnum.carRentals;
    }

    // Pet Care
    if (_containsAny(lowerMerchant,
        ['pet', 'petsmart', 'petco', 'vet', 'veterinary', 'animal'])) {
      if (_containsAny(lowerMerchant,
          ['vet', 'veterinary', 'animal clinic', 'animal hospital'])) {
        return CategoryEnum.vetVisits;
      }
      return CategoryEnum.petFood;
    }

    // Check items for category hints
    if (_containsAny(itemNames,
        ['burger', 'fries', 'pizza', 'chicken', 'sandwich', 'taco'])) {
      return CategoryEnum.fastFood;
    }
    if (_containsAny(itemNames,
        ['milk', 'bread', 'eggs', 'vegetables', 'fruit', 'meat', 'cheese'])) {
      return CategoryEnum.groceries;
    }
    if (_containsAny(
        itemNames, ['coffee', 'latte', 'espresso', 'cappuccino', 'mocha'])) {
      return CategoryEnum.coffeeShops;
    }
    if (_containsAny(itemNames, ['gas', 'fuel', 'diesel', 'petrol'])) {
      return CategoryEnum.gasFuel;
    }

    return CategoryEnum.otherUncategorized;
  }

  static bool _containsAny(String text, List<String> keywords) {
    final lower = text.toLowerCase();
    return keywords.any((keyword) => lower.contains(keyword));
  }

  static double? _parseTax(String text) {
    for (final keyword in fieldKeywords['tax']!) {
      for (final line in text.split('\n')) {
        if (line.toLowerCase().contains(keyword)) {
          return _extractAmountFromLine(line);
        }
      }
    }
    return null;
  }

  static double? _parseSubtotal(String text) {
    for (final keyword in fieldKeywords['subtotal']!) {
      for (final line in text.split('\n')) {
        if (line.toLowerCase().contains(keyword)) {
          return _extractAmountFromLine(line);
        }
      }
    }
    return null;
  }
}

class ParsedReceipt {
  final String? merchantName;
  final double? totalAmount;
  final DateTime? transactionDate;
  final double totalConfidence;
  final String rawText;
  final String? currency;
  final String? invoiceNumber;
  final List<ReceiptItem> items;
  final double? taxAmount;
  final double? subtotal;
  final CategoryEnum category;
  final bool conflictDetected;

  ParsedReceipt({
    required this.category,
    required this.rawText,
    this.merchantName,
    this.totalAmount,
    this.transactionDate,
    this.totalConfidence = 0.0,
    this.currency,
    this.invoiceNumber,
    this.items = const [],
    this.taxAmount,
    this.subtotal,
    this.conflictDetected = false,
  });

  // Compatibility getters for existing call sites.
  double? get amount => totalAmount;
  DateTime? get date => transactionDate;
  String? get merchant => merchantName;

  bool get isAutoSavable => totalAmount != null && totalConfidence >= 0.85;

  @override
  String toString() {
    return '''
ParsedReceipt:
  Merchant: $merchantName
  Amount: ${currency ?? ''} $totalAmount
  Date: $transactionDate
  Invoice: $invoiceNumber
  Category: ${category.title()}
  Subtotal: $subtotal
  Tax: $taxAmount
  Items: ${items.length}
  Confidence: $totalConfidence
  AutoSavable: $isAutoSavable
''';
  }
}

class ReceiptItem {
  final String name;
  final double price;

  ReceiptItem({required this.name, required this.price});
}

class _AmountCandidate {
  final double amount;
  final int lineIndex;
  final String line;
  final bool hasTotalKeyword;
  final bool hasSubtotalKeyword;
  final bool hasTaxKeyword;
  final bool hasTipKeyword;
  final bool hasDiscountKeyword;
  double score;

  _AmountCandidate({
    required this.amount,
    required this.lineIndex,
    required this.line,
    required this.hasTotalKeyword,
    required this.hasSubtotalKeyword,
    required this.hasTaxKeyword,
    required this.hasTipKeyword,
    required this.hasDiscountKeyword,
    this.score = 0.0,
  });
}

class _TotalParseResult {
  final double? amount;
  final double confidence;
  final bool conflictDetected;

  const _TotalParseResult({
    required this.amount,
    required this.confidence,
    required this.conflictDetected,
  });
}
