import 'package:intl/intl.dart';
import 'package:spender/util/enums/app_enums.dart';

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
  };

  static Parsedeceipt(String rawText) {
    final amount = _parseAmount(rawText);
    final currency = _parseCurrency(rawText);
    final date = _parseDate(rawText);
    final merchant = _parseMerchant(rawText);
    final invoiceNumber = _parseInvoiceNumber(rawText);
    final items = _parseItems(rawText);
    final taxAmount = _parseTax(rawText);
    final subtotal = _parseSubtotal(rawText);
    final category = _detectCategory(rawText, merchant, items);

    return ParsedReceipt(
      amount: amount,
      currency: currency,
      date: date,
      merchant: merchant,
      invoiceNumber: invoiceNumber,
      items: items,
      taxAmount: taxAmount,
      subtotal: subtotal,
      category: category,
      rawText: rawText,
    );
  }

  static double? _parseAmount(String text) {
    final lines = text.split('\n');

    // Priority 1: Look for "total" keywords
    for (final keyword in fieldKeywords['total']!) {
      for (final line in lines) {
        if (line.toLowerCase().contains(keyword)) {
          final amount = _extractAmountFromLine(line);
          if (amount != null) return amount;
        }
      }
    }

    // Priority 2: Look for largest amount (likely total)
    double? largestAmount;
    for (final line in lines) {
      final amount = _extractAmountFromLine(line);
      if (amount != null) {
        if (largestAmount == null || amount > largestAmount) {
          largestAmount = amount;
        }
      }
    }

    return largestAmount;
  }

  static double? _extractAmountFromLine(String line) {
    // Build comprehensive currency pattern
    final currencySymbols =
        currencyPatterns.map((c) => c['symbol'] as String).join('|');

    // Match patterns like: $123.45, 123.45, 1,234.56, 1 234.56
    final patterns = [
      // With currency symbol
      RegExp(
        r'(?:' +
            currencySymbols +
            r')\s*(\d{1,3}(?:[,.\s]\d{3})*(?:[.,]\d{1,2})?)',
        caseSensitive: false,
      ),
      // Amount before currency
      RegExp(
        r'(\d{1,3}(?:[,.\s]\d{3})*(?:[.,]\d{1,2})?)\s*(?:' +
            currencySymbols +
            r')',
        caseSensitive: false,
      ),
      // Standalone numbers
      RegExp(r'\b(\d{1,3}(?:[,.\s]\d{3})*(?:[.,]\d{1,2})?)\b'),
    ];

    for (final pattern in patterns) {
      final match = pattern.firstMatch(line);
      if (match != null) {
        final amountStr = match
            .group(1)!
            .replaceAll(',', '')
            .replaceAll(' ', '')
            .replaceAll(
                RegExp(r'\.(?=\d{3})'), ''); // Remove thousand separators
        final amount = double.tryParse(amountStr);
        if (amount != null && amount > 0) return amount;
      }
    }

    return null;
  }

  static String? _parseCurrency(String text) {
    for (final currency in currencyPatterns) {
      final pattern =
          RegExp(currency['symbol'] as String, caseSensitive: false);
      if (pattern.hasMatch(text)) {
        return currency['code'] as String;
      }
    }

    // Check for currency codes (USD, EUR, etc.)
    final codes = currencyPatterns.map((c) => c['code'] as String).join('|');
    final codePattern = RegExp(r'\b(' + codes + r')\b', caseSensitive: false);
    final match = codePattern.firstMatch(text);

    return match?.group(1)?.toUpperCase();
  }

  static DateTime? _parseDate(String text) {
    final lines = text.split('\n');

    // Look near date keywords first
    for (final keyword in fieldKeywords['date']!) {
      for (final line in lines) {
        if (line.toLowerCase().contains(keyword)) {
          final date = _extractDateFromLine(line);
          if (date != null) return date;
        }
      }
    }

    // Try all lines
    for (final line in lines) {
      final date = _extractDateFromLine(line);
      if (date != null) return date;
    }

    return null;
  }

  static DateTime? _extractDateFromLine(String line) {
    for (final format in dateFormats) {
      try {
        // Extract potential date strings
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
      } catch (_) {
        continue;
      }
    }
    return null;
  }

  static String? _parseMerchant(String text) {
    final lines = text.split('\n').where((l) => l.trim().isNotEmpty).toList();
    if (lines.isEmpty) return null;

    // First non-empty line is usually merchant name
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
    return lower.contains(RegExp(r'\d{2}[\/\-\.]\d{2}')) || // Contains date
        lower.contains(RegExp(r'invoice|receipt|bill|#')) ||
        _extractAmountFromLine(line) != null; // Contains amount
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

      // Look for lines with item name and price
      final amount = _extractAmountFromLine(trimmed);
      if (amount != null && amount > 0) {
        // Extract item name (text before amount)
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

    // Default to other/uncategorized
    return CategoryEnum.otherUncategorized;
  }

  static bool _containsAny(String text, List<String> keywords) {
    return keywords.any((keyword) => text.contains(keyword));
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
  final double? amount;
  final String? currency;
  final DateTime? date;
  final String? merchant;
  final String? invoiceNumber;
  final List<ReceiptItem> items;
  final double? taxAmount;
  final double? subtotal;
  final CategoryEnum category;
  final String rawText;

  ParsedReceipt({
    required this.category,
    required this.rawText,
    this.amount,
    this.currency,
    this.date,
    this.merchant,
    this.invoiceNumber,
    this.items = const [],
    this.taxAmount,
    this.subtotal,
  });

  @override
  String toString() {
    return '''
ParsedReceipt:
  Merchant: $merchant
  Amount: ${currency ?? ''} $amount
  Date: $date
  Invoice: $invoiceNumber
  Category: ${category.title()}
  Subtotal: $subtotal
  Tax: $taxAmount
  Items: ${items.length}
''';
  }
}

class ReceiptItem {
  final String name;
  final double price;

  ReceiptItem({required this.name, required this.price});
}

// Updated getReceipt method
