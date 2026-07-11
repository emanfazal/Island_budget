import 'package:flutter/material.dart';
import 'package:spender/gen/assets.gen.dart';
import 'package:tabler_icons/tabler_icons.dart';

enum AccountCategoryEnum {
  bank,
  digital;

  String title() {
    switch (this) {
      case AccountCategoryEnum.bank:
        return 'Bahamian Bank Account';
      case AccountCategoryEnum.digital:
        return 'Digital Wallet';
    }
  }

  String subTitle() {
    switch (this) {
      case AccountCategoryEnum.bank:
        return 'Add your local bank account';
      case AccountCategoryEnum.digital:
        return 'Connect your digital wallet';
    }
  }

  String icon() {
    switch (this) {
      case AccountCategoryEnum.bank:
        return "🏦";
      case AccountCategoryEnum.digital:
        return "💳";
    }
  }

  static AccountCategoryEnum? fromString(String? value) {
    switch (value) {
      case 'bank':
        return AccountCategoryEnum.bank;
      case 'digital':
        return AccountCategoryEnum.digital;
      default:
        return null;
    }
  }
}

enum DigitalWalletEnum {
  sandDollar,
  sunCash,
  islandPay,
  canhNGo,
  kanooPay;

  String title() {
    switch (this) {
      case DigitalWalletEnum.sandDollar:
        return 'Sand Dollar';
      case DigitalWalletEnum.sunCash:
        return 'Sun Cash';
      case DigitalWalletEnum.islandPay:
        return 'Island Pay';
      case DigitalWalletEnum.canhNGo:
        return 'Canh N\' Go';
      case DigitalWalletEnum.kanooPay:
        return 'Kanoo Pay';
    }
  }

  String icon() {
    switch (this) {
      case DigitalWalletEnum.sandDollar:
        return Assets.pngs.sandollarLogo.path;
      case DigitalWalletEnum.sunCash:
        return Assets.pngs.suncashLogo.path;
      case DigitalWalletEnum.islandPay:
        return Assets.pngs.islandpayLogo.path;
      case DigitalWalletEnum.canhNGo:
        return Assets.pngs.cashngoLogo.path;
      case DigitalWalletEnum.kanooPay:
        return Assets.pngs.kanoo.path;
    }
  }

  static DigitalWalletEnum? fromString(String? value) {
    switch (value) {
      case 'sandDollar':
        return DigitalWalletEnum.sandDollar;
      case 'sunCash':
        return DigitalWalletEnum.sunCash;
      case 'islandPay':
        return DigitalWalletEnum.islandPay;
      case 'canhNGo':
        return DigitalWalletEnum.canhNGo;
      case 'kanooPay':
        return DigitalWalletEnum.kanooPay;
      default:
        return null;
    }
  }
}

enum BankAccountEnum {
  bahamas,
  scotiaBank,
  caribbean,
  commonWealth,
  bob,
  fideltiy;

  String title() {
    switch (this) {
      case BankAccountEnum.bahamas:
        return 'RBC Bahamas';
      case BankAccountEnum.scotiaBank:
        return 'Scotia Bank';
      case BankAccountEnum.caribbean:
        return 'First Caribbean';
      case BankAccountEnum.commonWealth:
        return 'Common Wealth';
      case BankAccountEnum.bob:
        return 'Bob';
      case BankAccountEnum.fideltiy:
        return 'Fideltiy';
    }
  }

  String icon() {
    switch (this) {
      case BankAccountEnum.bahamas:
        return Assets.pngs.bankofthebahamas.path;
      case BankAccountEnum.scotiaBank:
        return Assets.pngs.bankofthebahamas.path;
      case BankAccountEnum.caribbean:
        return Assets.pngs.cbic.path;
      case BankAccountEnum.commonWealth:
        return Assets.pngs.cb.path;
      case BankAccountEnum.bob:
        return Assets.pngs.bankofthebahamas.path;
      case BankAccountEnum.fideltiy:
        return Assets.pngs.fidelity.path;
    }
  }

  static BankAccountEnum? fromString(String? value) {
    switch (value) {
      case 'bahamas':
        return BankAccountEnum.bahamas;
      case 'scotiaBank':
        return BankAccountEnum.scotiaBank;
      case 'caribbean':
        return BankAccountEnum.caribbean;
      case 'commonWealth':
        return BankAccountEnum.commonWealth;
      case 'bob':
        return BankAccountEnum.bob;
      case 'fideltiy':
        return BankAccountEnum.fideltiy;
      default:
        return null;
    }
  }
}

enum AccountTypeEnum {
  savings,
  checking,
  business,
  other;

  String title() {
    switch (this) {
      case AccountTypeEnum.savings:
        return 'Savings';
      case AccountTypeEnum.checking:
        return 'Checking';
      case AccountTypeEnum.business:
        return 'Business';
      case AccountTypeEnum.other:
        return 'Other';
    }
  }

  static AccountTypeEnum? fromString(String? value) {
    switch (value) {
      case 'savings':
        return AccountTypeEnum.savings;
      case 'checking':
        return AccountTypeEnum.checking;
      case 'business':
        return AccountTypeEnum.business;
      case 'other':
        return AccountTypeEnum.other;
      default:
        return null;
    }
  }
}

enum TransactionTypeEnum {
  income,
  expense;

  String title() {
    switch (this) {
      case TransactionTypeEnum.income:
        return 'Income';
      case TransactionTypeEnum.expense:
        return 'Expense';
    }
  }

  static TransactionTypeEnum fromString(String type) {
    switch (type) {
      case 'Income':
        return TransactionTypeEnum.income;
      case 'Expense':
        return TransactionTypeEnum.expense;
      default:
        return TransactionTypeEnum.income; // Default value in case of an invalid string or null
    }
  }
}

enum CategoryGroup {
  homeUtilities,
  foodDining,
  transportationAuto,
  billsSubscriptions,
  income,
  financeFees,
  shopping,
  healthWellness,
  entertainmentLeisure,
  familyPersonal,
  petCare,
  donationsCharitable,
  travel,
  businessExpenses,
  goalsSavings,
  investments,
  other;

  String get emoji {
    switch (this) {
      case CategoryGroup.homeUtilities:
        return '🏠';
      case CategoryGroup.foodDining:
        return '🍽';
      case CategoryGroup.transportationAuto:
        return '🚗';
      case CategoryGroup.billsSubscriptions:
        return '📱';
      case CategoryGroup.income:
        return '💰';
      case CategoryGroup.financeFees:
        return '💳';
      case CategoryGroup.shopping:
        return '🛍';
      case CategoryGroup.healthWellness:
        return '❤';
      case CategoryGroup.entertainmentLeisure:
        return '🎉';
      case CategoryGroup.familyPersonal:
        return '👨‍👩‍👧';
      case CategoryGroup.petCare:
        return '🐶';
      case CategoryGroup.donationsCharitable:
        return '🧭';
      case CategoryGroup.travel:
        return '✈';
      case CategoryGroup.businessExpenses:
        return '🧾';
      case CategoryGroup.goalsSavings:
        return '🎯';
      case CategoryGroup.investments:
        return '📈';
      case CategoryGroup.other:
        return '📦';
    }
  }

  String get displayName {
    switch (this) {
      case CategoryGroup.homeUtilities:
        return 'Home & Utilities';
      case CategoryGroup.foodDining:
        return 'Food & Dining';
      case CategoryGroup.transportationAuto:
        return 'Transportation & Auto';
      case CategoryGroup.billsSubscriptions:
        return 'Bills & Subscriptions';
      case CategoryGroup.income:
        return 'Income';
      case CategoryGroup.financeFees:
        return 'Finance & Fees';
      case CategoryGroup.shopping:
        return 'Shopping';
      case CategoryGroup.healthWellness:
        return 'Health & Wellness';
      case CategoryGroup.entertainmentLeisure:
        return 'Entertainment & Leisure';
      case CategoryGroup.familyPersonal:
        return 'Family & Personal';
      case CategoryGroup.petCare:
        return 'Pet Care';
      case CategoryGroup.donationsCharitable:
        return 'Donations & Charitable Giving';
      case CategoryGroup.travel:
        return 'Travel';
      case CategoryGroup.businessExpenses:
        return 'Business Expenses';
      case CategoryGroup.goalsSavings:
        return 'Goals & Savings';
      case CategoryGroup.investments:
        return 'Investments';
      case CategoryGroup.other:
        return 'Other / Uncategorized';
    }
  }

  Color get color {
    switch (this) {
      case CategoryGroup.homeUtilities:
        return const Color(0xFF3B82F6); // Blue
      case CategoryGroup.foodDining:
        return const Color(0xFF10B981); // Green
      case CategoryGroup.transportationAuto:
        return const Color(0xFFF59E0B); // Amber
      case CategoryGroup.billsSubscriptions:
        return const Color(0xFF8B5CF6); // Purple
      case CategoryGroup.income:
        return const Color(0xFF34D399); // Emerald
      case CategoryGroup.financeFees:
        return const Color(0xFFEF4444); // Red
      case CategoryGroup.shopping:
        return const Color(0xFFEC4899); // Pink
      case CategoryGroup.healthWellness:
        return const Color(0xFFF43F5E); // Rose
      case CategoryGroup.entertainmentLeisure:
        return const Color(0xFFFBBF24); // Yellow
      case CategoryGroup.familyPersonal:
        return const Color(0xFF06B6D4); // Cyan
      case CategoryGroup.petCare:
        return const Color(0xFF84CC16); // Lime
      case CategoryGroup.donationsCharitable:
        return const Color(0xFFA855F7); // Violet
      case CategoryGroup.travel:
        return const Color(0xFF0EA5E9); // Sky
      case CategoryGroup.businessExpenses:
        return const Color(0xFF78716C); // Stone
      case CategoryGroup.goalsSavings:
        return const Color(0xFF10B981); // Emerald
      case CategoryGroup.investments:
        return const Color(0xFFF59E0B); // Amber
      case CategoryGroup.other:
        return const Color(0xFF6B7280); // Gray
    }
  }
}

enum CategoryEnum {
  // 🏠 Home & Utilities
  rent,
  mortgage,
  electricity,
  waterSewer,
  internet,
  homeSecurity,
  homeMaintenance,
  gasPropane,

  // 🍽 Food & Dining
  groceries,
  restaurants,
  fastFood,
  coffeeShops,
  delivery,

  // 🚗 Transportation & Auto
  gasFuel,
  carPayment,
  carInsurance,
  vehicleMaintenance,
  taxiBusRideshare,
  parking,

  // 📱 Bills & Subscriptions
  phone,
  streamingServices,
  cloudStorage,
  softwareAppSubscriptions,
  insurance,
  memberships,

  // 💰 Income
  salary,
  tips,
  sideHustle,
  businessIncome,
  refundsReimbursements,
  giftsReceived,

  // 💳 Finance & Fees
  bankFees,
  creditCardInterest,
  lateFees,
  loanPayments,
  transfersInternal,

  // 🛍 Shopping
  clothing,
  electronics,
  householdItems,
  onlineShopping,
  beautyPersonalCare,

  // ❤ Health & Wellness
  doctor,
  pharmacy,
  dental,
  vision,
  gymFitness,
  healthInsurance,

  // 🎉 Entertainment & Leisure
  movies,
  events,
  gaming,
  hobbies,
  nightlife,

  // 👨‍👩‍👧 Family & Personal
  childcare,
  schoolTuition,
  personalCare,
  familySupport,
  gifts,

  // 🐶 Pet Care
  petFood,
  vetVisits,
  petSupplies,
  grooming,

  // 🧭 Donations & Charitable Giving
  tithes,
  churchCharityDonations,
  fundraisers,
  communitySupport,

  // ✈ Travel
  flights,
  hotels,
  carRentals,
  travelDining,
  travelSpending,

  // 🧾 Business Expenses
  officeSupplies,
  businessTravel,
  toolsSoftware,
  marketingAds,
  professionalServices,

  // 🎯 Goals & Savings
  emergencyFund,
  goalSavings,
  sinkingFunds,
  vacationSavings,
  homeSavings,

  // 📈 Investments
  crypto,
  stocks,
  bonds,
  retirementContributions,
  investmentFees,

  // 📦 Other / Uncategorized
  otherUncategorized;

  /// Return items filtered by group
  static List<CategoryEnum> getByGroup(CategoryGroup group) {
    return CategoryEnum.values.where((e) => e.group == group).toList();
  }

  /// from String
  static CategoryEnum? fromString(String? value) {
    if (value == null) return null;

    // Convert to camelCase for matching
    // final camelCaseValue = value.toLowerCase().replaceAllMapped(
    //     RegExp(r'[^a-zA-Z0-9]+(.)'), (match) => match.group(1)!.toUpperCase());

    switch (value) {
      // 🏠 Home & Utilities
      case 'rent':
        return CategoryEnum.rent;
      case 'mortgage':
        return CategoryEnum.mortgage;
      case 'electricity':
        return CategoryEnum.electricity;
      case 'waterSewer':
        return CategoryEnum.waterSewer;
      case 'internet':
        return CategoryEnum.internet;
      case 'homeSecurity':
        return CategoryEnum.homeSecurity;
      case 'homeMaintenance':
        return CategoryEnum.homeMaintenance;
      case 'gasPropane':
        return CategoryEnum.gasPropane;

      // 🍽 Food & Dining
      case 'groceries':
        return CategoryEnum.groceries;
      case 'restaurants':
        return CategoryEnum.restaurants;
      case 'fastFood':
        return CategoryEnum.fastFood;
      case 'coffeeShops':
        return CategoryEnum.coffeeShops;
      case 'delivery':
        return CategoryEnum.delivery;

      // 🚗 Transportation & Auto
      case 'gasFuel':
        return CategoryEnum.gasFuel;
      case 'carPayment':
        return CategoryEnum.carPayment;
      case 'carInsurance':
        return CategoryEnum.carInsurance;
      case 'vehicleMaintenance':
        return CategoryEnum.vehicleMaintenance;
      case 'taxiBusRideshare':
        return CategoryEnum.taxiBusRideshare;
      case 'parking':
        return CategoryEnum.parking;

      // 📱 Bills & Subscriptions
      case 'phone':
        return CategoryEnum.phone;
      case 'streamingServices':
        return CategoryEnum.streamingServices;
      case 'cloudStorage':
        return CategoryEnum.cloudStorage;
      case 'softwareAppSubscriptions':
        return CategoryEnum.softwareAppSubscriptions;
      case 'insurance':
        return CategoryEnum.insurance;
      case 'memberships':
        return CategoryEnum.memberships;

      // 💰 Income
      case 'salary':
        return CategoryEnum.salary;
      case 'tips':
        return CategoryEnum.tips;
      case 'sideHustle':
        return CategoryEnum.sideHustle;
      case 'businessIncome':
        return CategoryEnum.businessIncome;
      case 'refundsReimbursements':
        return CategoryEnum.refundsReimbursements;
      case 'giftsReceived':
        return CategoryEnum.giftsReceived;

      // 💳 Finance & Fees
      case 'bankFees':
        return CategoryEnum.bankFees;
      case 'creditCardInterest':
        return CategoryEnum.creditCardInterest;
      case 'lateFees':
        return CategoryEnum.lateFees;
      case 'loanPayments':
        return CategoryEnum.loanPayments;
      case 'transfersInternal':
        return CategoryEnum.transfersInternal;

      // 🛍 Shopping
      case 'clothing':
        return CategoryEnum.clothing;
      case 'electronics':
        return CategoryEnum.electronics;
      case 'householdItems':
        return CategoryEnum.householdItems;
      case 'onlineShopping':
        return CategoryEnum.onlineShopping;
      case 'beautyPersonalCare':
        return CategoryEnum.beautyPersonalCare;

      // ❤ Health & Wellness
      case 'doctor':
        return CategoryEnum.doctor;
      case 'pharmacy':
        return CategoryEnum.pharmacy;
      case 'dental':
        return CategoryEnum.dental;
      case 'vision':
        return CategoryEnum.vision;
      case 'gymFitness':
        return CategoryEnum.gymFitness;
      case 'healthInsurance':
        return CategoryEnum.healthInsurance;

      // 🎉 Entertainment & Leisure
      case 'movies':
        return CategoryEnum.movies;
      case 'events':
        return CategoryEnum.events;
      case 'gaming':
        return CategoryEnum.gaming;
      case 'hobbies':
        return CategoryEnum.hobbies;
      case 'nightlife':
        return CategoryEnum.nightlife;

      // 👨‍👩‍👧 Family & Personal
      case 'childcare':
        return CategoryEnum.childcare;
      case 'schoolTuition':
        return CategoryEnum.schoolTuition;
      case 'personalCare':
        return CategoryEnum.personalCare;
      case 'familySupport':
        return CategoryEnum.familySupport;
      case 'gifts':
        return CategoryEnum.gifts;

      // 🐶 Pet Care
      case 'petFood':
        return CategoryEnum.petFood;
      case 'vetVisits':
        return CategoryEnum.vetVisits;
      case 'petSupplies':
        return CategoryEnum.petSupplies;
      case 'grooming':
        return CategoryEnum.grooming;

      // 🧭 Donations & Charitable Giving
      case 'tithes':
        return CategoryEnum.tithes;
      case 'churchCharityDonations':
        return CategoryEnum.churchCharityDonations;
      case 'fundraisers':
        return CategoryEnum.fundraisers;
      case 'communitySupport':
        return CategoryEnum.communitySupport;

      // ✈ Travel
      case 'flights':
        return CategoryEnum.flights;
      case 'hotels':
        return CategoryEnum.hotels;
      case 'carRentals':
        return CategoryEnum.carRentals;
      case 'travelDining':
        return CategoryEnum.travelDining;
      case 'travelSpending':
        return CategoryEnum.travelSpending;

      // 🧾 Business Expenses
      case 'officeSupplies':
        return CategoryEnum.officeSupplies;
      case 'businessTravel':
        return CategoryEnum.businessTravel;
      case 'toolsSoftware':
        return CategoryEnum.toolsSoftware;
      case 'marketingAds':
        return CategoryEnum.marketingAds;
      case 'professionalServices':
        return CategoryEnum.professionalServices;

      // 🎯 Goals & Savings
      case 'emergencyFund':
        return CategoryEnum.emergencyFund;
      case 'goalSavings':
        return CategoryEnum.goalSavings;
      case 'sinkingFunds':
        return CategoryEnum.sinkingFunds;
      case 'vacationSavings':
        return CategoryEnum.vacationSavings;
      case 'homeSavings':
        return CategoryEnum.homeSavings;

      // 📈 Investments
      case 'crypto':
        return CategoryEnum.crypto;
      case 'stocks':
        return CategoryEnum.stocks;
      case 'bonds':
        return CategoryEnum.bonds;
      case 'retirementContributions':
        return CategoryEnum.retirementContributions;
      case 'investmentFees':
        return CategoryEnum.investmentFees;

      // 📦 Other / Uncategorized
      case 'otherUncategorized':
        return CategoryEnum.otherUncategorized;

      default:
        return null;
    }
  }

  /// the parent group of this enum item
  CategoryGroup get group {
    switch (this) {
      // 🏠 Home & Utilities
      case CategoryEnum.rent:
      case CategoryEnum.mortgage:
      case CategoryEnum.electricity:
      case CategoryEnum.waterSewer:
      case CategoryEnum.internet:
      case CategoryEnum.homeSecurity:
      case CategoryEnum.homeMaintenance:
      case CategoryEnum.gasPropane:
        return CategoryGroup.homeUtilities;

      // 🍽 Food & Dining
      case CategoryEnum.groceries:
      case CategoryEnum.restaurants:
      case CategoryEnum.fastFood:
      case CategoryEnum.coffeeShops:
      case CategoryEnum.delivery:
        return CategoryGroup.foodDining;

      // 🚗 Transportation & Auto
      case CategoryEnum.gasFuel:
      case CategoryEnum.carPayment:
      case CategoryEnum.carInsurance:
      case CategoryEnum.vehicleMaintenance:
      case CategoryEnum.taxiBusRideshare:
      case CategoryEnum.parking:
        return CategoryGroup.transportationAuto;

      // 📱 Bills & Subscriptions
      case CategoryEnum.phone:
      case CategoryEnum.streamingServices:
      case CategoryEnum.cloudStorage:
      case CategoryEnum.softwareAppSubscriptions:
      case CategoryEnum.insurance:
      case CategoryEnum.memberships:
        return CategoryGroup.billsSubscriptions;

      // 💰 Income
      case CategoryEnum.salary:
      case CategoryEnum.tips:
      case CategoryEnum.sideHustle:
      case CategoryEnum.businessIncome:
      case CategoryEnum.refundsReimbursements:
      case CategoryEnum.giftsReceived:
        return CategoryGroup.income;

      // 💳 Finance & Fees
      case CategoryEnum.bankFees:
      case CategoryEnum.creditCardInterest:
      case CategoryEnum.lateFees:
      case CategoryEnum.loanPayments:
      case CategoryEnum.transfersInternal:
        return CategoryGroup.financeFees;

      // 🛍 Shopping
      case CategoryEnum.clothing:
      case CategoryEnum.electronics:
      case CategoryEnum.householdItems:
      case CategoryEnum.onlineShopping:
      case CategoryEnum.beautyPersonalCare:
        return CategoryGroup.shopping;

      // ❤ Health & Wellness
      case CategoryEnum.doctor:
      case CategoryEnum.pharmacy:
      case CategoryEnum.dental:
      case CategoryEnum.vision:
      case CategoryEnum.gymFitness:
      case CategoryEnum.healthInsurance:
        return CategoryGroup.healthWellness;

      // 🎉 Entertainment & Leisure
      case CategoryEnum.movies:
      case CategoryEnum.events:
      case CategoryEnum.gaming:
      case CategoryEnum.hobbies:
      case CategoryEnum.nightlife:
        return CategoryGroup.entertainmentLeisure;

      // 👨‍👩‍👧 Family & Personal
      case CategoryEnum.childcare:
      case CategoryEnum.schoolTuition:
      case CategoryEnum.personalCare:
      case CategoryEnum.familySupport:
      case CategoryEnum.gifts:
        return CategoryGroup.familyPersonal;

      // 🐶 Pet Care
      case CategoryEnum.petFood:
      case CategoryEnum.vetVisits:
      case CategoryEnum.petSupplies:
      case CategoryEnum.grooming:
        return CategoryGroup.petCare;

      // 🧭 Donations & Charitable Giving
      case CategoryEnum.tithes:
      case CategoryEnum.churchCharityDonations:
      case CategoryEnum.fundraisers:
      case CategoryEnum.communitySupport:
        return CategoryGroup.donationsCharitable;

      // ✈ Travel
      case CategoryEnum.flights:
      case CategoryEnum.hotels:
      case CategoryEnum.carRentals:
      case CategoryEnum.travelDining:
      case CategoryEnum.travelSpending:
        return CategoryGroup.travel;

      // 🧾 Business Expenses
      case CategoryEnum.officeSupplies:
      case CategoryEnum.businessTravel:
      case CategoryEnum.toolsSoftware:
      case CategoryEnum.marketingAds:
      case CategoryEnum.professionalServices:
        return CategoryGroup.businessExpenses;

      // 🎯 Goals & Savings
      case CategoryEnum.emergencyFund:
      case CategoryEnum.goalSavings:
      case CategoryEnum.sinkingFunds:
      case CategoryEnum.vacationSavings:
      case CategoryEnum.homeSavings:
        return CategoryGroup.goalsSavings;

      // 📈 Investments
      case CategoryEnum.crypto:
      case CategoryEnum.stocks:
      case CategoryEnum.bonds:
      case CategoryEnum.retirementContributions:
      case CategoryEnum.investmentFees:
        return CategoryGroup.investments;

      // 📦 Other / Uncategorized
      case CategoryEnum.otherUncategorized:
        return CategoryGroup.other;
    }
  }

  String title() {
    switch (this) {
      // 🏠 Home & Utilities
      case CategoryEnum.rent:
        return 'Rent';
      case CategoryEnum.mortgage:
        return 'Mortgage';
      case CategoryEnum.electricity:
        return 'Electricity';
      case CategoryEnum.waterSewer:
        return 'Water / Sewer';
      case CategoryEnum.internet:
        return 'Internet';
      case CategoryEnum.homeSecurity:
        return 'Home Security';
      case CategoryEnum.homeMaintenance:
        return 'Home Maintenance';
      case CategoryEnum.gasPropane:
        return 'Gas (Propane)';

      // 🍽 Food & Dining
      case CategoryEnum.groceries:
        return 'Groceries';
      case CategoryEnum.restaurants:
        return 'Restaurants';
      case CategoryEnum.fastFood:
        return 'Fast Food';
      case CategoryEnum.coffeeShops:
        return 'Coffee Shops';
      case CategoryEnum.delivery:
        return 'Delivery';

      // 🚗 Transportation & Auto
      case CategoryEnum.gasFuel:
        return 'Gas / Fuel';
      case CategoryEnum.carPayment:
        return 'Car Payment';
      case CategoryEnum.carInsurance:
        return 'Car Insurance';
      case CategoryEnum.vehicleMaintenance:
        return 'Vehicle Maintenance';
      case CategoryEnum.taxiBusRideshare:
        return 'Taxi / Bus / Rideshare';
      case CategoryEnum.parking:
        return 'Parking';

      // 📱 Bills & Subscriptions
      case CategoryEnum.phone:
        return 'Phone';
      case CategoryEnum.streamingServices:
        return 'Streaming Services';
      case CategoryEnum.cloudStorage:
        return 'Cloud Storage';
      case CategoryEnum.softwareAppSubscriptions:
        return 'Software / App Subscriptions';
      case CategoryEnum.insurance:
        return 'Insurance';
      case CategoryEnum.memberships:
        return 'Memberships';

      // 💰 Income
      case CategoryEnum.salary:
        return 'Salary';
      case CategoryEnum.tips:
        return 'Tips';
      case CategoryEnum.sideHustle:
        return 'Side Hustle';
      case CategoryEnum.businessIncome:
        return 'Business Income';
      case CategoryEnum.refundsReimbursements:
        return 'Refunds / Reimbursements';
      case CategoryEnum.giftsReceived:
        return 'Gifts Received';

      // 💳 Finance & Fees
      case CategoryEnum.bankFees:
        return 'Bank Fees';
      case CategoryEnum.creditCardInterest:
        return 'Credit Card Interest';
      case CategoryEnum.lateFees:
        return 'Late Fees';
      case CategoryEnum.loanPayments:
        return 'Loan Payments';
      case CategoryEnum.transfersInternal:
        return 'Transfers (Internal)';

      // 🛍 Shopping
      case CategoryEnum.clothing:
        return 'Clothing';
      case CategoryEnum.electronics:
        return 'Electronics';
      case CategoryEnum.householdItems:
        return 'Household Items';
      case CategoryEnum.onlineShopping:
        return 'Online Shopping';
      case CategoryEnum.beautyPersonalCare:
        return 'Beauty / Personal Care';

      // ❤ Health & Wellness
      case CategoryEnum.doctor:
        return 'Doctor';
      case CategoryEnum.pharmacy:
        return 'Pharmacy';
      case CategoryEnum.dental:
        return 'Dental';
      case CategoryEnum.vision:
        return 'Vision';
      case CategoryEnum.gymFitness:
        return 'Gym / Fitness';
      case CategoryEnum.healthInsurance:
        return 'Health Insurance';

      // 🎉 Entertainment & Leisure
      case CategoryEnum.movies:
        return 'Movies';
      case CategoryEnum.events:
        return 'Events';
      case CategoryEnum.gaming:
        return 'Gaming';
      case CategoryEnum.hobbies:
        return 'Hobbies';
      case CategoryEnum.nightlife:
        return 'Nightlife';

      // 👨‍👩‍👧 Family & Personal
      case CategoryEnum.childcare:
        return 'Childcare';
      case CategoryEnum.schoolTuition:
        return 'School / Tuition';
      case CategoryEnum.personalCare:
        return 'Personal Care';
      case CategoryEnum.familySupport:
        return 'Family Support';
      case CategoryEnum.gifts:
        return 'Gifts';

      // 🐶 Pet Care
      case CategoryEnum.petFood:
        return 'Pet Food';
      case CategoryEnum.vetVisits:
        return 'Vet Visits';
      case CategoryEnum.petSupplies:
        return 'Pet Supplies';
      case CategoryEnum.grooming:
        return 'Grooming';

      // 🧭 Donations & Charitable Giving
      case CategoryEnum.tithes:
        return 'Tithes';
      case CategoryEnum.churchCharityDonations:
        return 'Church / Charity Donations';
      case CategoryEnum.fundraisers:
        return 'Fundraisers';
      case CategoryEnum.communitySupport:
        return 'Community Support';

      // ✈ Travel
      case CategoryEnum.flights:
        return 'Flights';
      case CategoryEnum.hotels:
        return 'Hotels';
      case CategoryEnum.carRentals:
        return 'Car Rentals';
      case CategoryEnum.travelDining:
        return 'Travel Dining';
      case CategoryEnum.travelSpending:
        return 'Travel Spending';

      // 🧾 Business Expenses
      case CategoryEnum.officeSupplies:
        return 'Office Supplies';
      case CategoryEnum.businessTravel:
        return 'Business Travel';
      case CategoryEnum.toolsSoftware:
        return 'Tools / Software';
      case CategoryEnum.marketingAds:
        return 'Marketing / Ads';
      case CategoryEnum.professionalServices:
        return 'Professional Services';

      // 🎯 Goals & Savings
      case CategoryEnum.emergencyFund:
        return 'Emergency Fund';
      case CategoryEnum.goalSavings:
        return 'Goal Savings';
      case CategoryEnum.sinkingFunds:
        return 'Sinking Funds';
      case CategoryEnum.vacationSavings:
        return 'Vacation Savings';
      case CategoryEnum.homeSavings:
        return 'Home Savings';

      // 📈 Investments
      case CategoryEnum.crypto:
        return 'Crypto';
      case CategoryEnum.stocks:
        return 'Stocks';
      case CategoryEnum.bonds:
        return 'Bonds';
      case CategoryEnum.retirementContributions:
        return 'Retirement Contributions';
      case CategoryEnum.investmentFees:
        return 'Investment Fees';

      // 📦 Other / Uncategorized
      case CategoryEnum.otherUncategorized:
        return 'Other / Uncategorized';
    }
  }

  IconData get icon {
    switch (this) {
      // 🏠 Home & Utilities
      case CategoryEnum.rent:
        return TablerIcons.home;
      case CategoryEnum.mortgage:
        return TablerIcons.building_bank;
      case CategoryEnum.electricity:
        return TablerIcons.bolt;
      case CategoryEnum.waterSewer:
        return TablerIcons.droplet;
      case CategoryEnum.internet:
        return TablerIcons.wifi;
      case CategoryEnum.homeSecurity:
        return TablerIcons.shield_lock;
      case CategoryEnum.homeMaintenance:
        return TablerIcons.tools;
      case CategoryEnum.gasPropane:
        return TablerIcons.flame;

      // 🍽 Food & Dining
      case CategoryEnum.groceries:
        return TablerIcons.shopping_bag;
      case CategoryEnum.restaurants:
        return TablerIcons.wallet;
      case CategoryEnum.fastFood:
        return TablerIcons.baguette;
      case CategoryEnum.coffeeShops:
        return TablerIcons.coffee;
      case CategoryEnum.delivery:
        return TablerIcons.truck_delivery;

      // 🚗 Transportation & Auto
      case CategoryEnum.gasFuel:
        return TablerIcons.gas_station;
      case CategoryEnum.carPayment:
        return TablerIcons.car;
      case CategoryEnum.carInsurance:
        return TablerIcons.shield_check;
      case CategoryEnum.vehicleMaintenance:
        return TablerIcons.settings;
      case CategoryEnum.taxiBusRideshare:
        return TablerIcons.bus;
      case CategoryEnum.parking:
        return TablerIcons.parking;

      // 📱 Bills & Subscriptions
      case CategoryEnum.phone:
        return TablerIcons.device_mobile;
      case CategoryEnum.streamingServices:
        return TablerIcons.device_tv;
      case CategoryEnum.cloudStorage:
        return TablerIcons.cloud;
      case CategoryEnum.softwareAppSubscriptions:
        return TablerIcons.apps;
      case CategoryEnum.insurance:
        return TablerIcons.shield;
      case CategoryEnum.memberships:
        return TablerIcons.id;

      // 💰 Income
      case CategoryEnum.salary:
        return TablerIcons.briefcase;
      case CategoryEnum.tips:
        return TablerIcons.coins;
      case CategoryEnum.sideHustle:
        return TablerIcons.building_store;
      case CategoryEnum.businessIncome:
        return TablerIcons.chart_line;
      case CategoryEnum.refundsReimbursements:
        return TablerIcons.arrow_back;
      case CategoryEnum.giftsReceived:
        return TablerIcons.gift;

      // 💳 Finance & Fees
      case CategoryEnum.bankFees:
        return TablerIcons.credit_card;
      case CategoryEnum.creditCardInterest:
        return TablerIcons.percentage;
      case CategoryEnum.lateFees:
        return TablerIcons.alert_circle;
      case CategoryEnum.loanPayments:
        return TablerIcons.currency;
      case CategoryEnum.transfersInternal:
        return TablerIcons.swipe;

      // 🛍 Shopping
      case CategoryEnum.clothing:
        return TablerIcons.shirt;
      case CategoryEnum.electronics:
        return TablerIcons.device_laptop;
      case CategoryEnum.householdItems:
        return TablerIcons.chair_director;
      case CategoryEnum.onlineShopping:
        return TablerIcons.shopping_cart;
      case CategoryEnum.beautyPersonalCare:
        return TablerIcons.heart;

      // ❤ Health & Wellness
      case CategoryEnum.doctor:
        return TablerIcons.stethoscope;
      case CategoryEnum.pharmacy:
        return TablerIcons.pill;
      case CategoryEnum.dental:
        return TablerIcons.dental;
      case CategoryEnum.vision:
        return TablerIcons.eye;
      case CategoryEnum.gymFitness:
        return TablerIcons.activity;
      case CategoryEnum.healthInsurance:
        return TablerIcons.heartbeat;

      // 🎉 Entertainment & Leisure
      case CategoryEnum.movies:
        return TablerIcons.movie;
      case CategoryEnum.events:
        return TablerIcons.ticket;
      case CategoryEnum.gaming:
        return TablerIcons.device_gamepad;
      case CategoryEnum.hobbies:
        return TablerIcons.palette;
      case CategoryEnum.nightlife:
        return TablerIcons.glass_full;

      // 👨‍👩‍👧 Family & Personal
      case CategoryEnum.childcare:
        return TablerIcons.baby_carriage;
      case CategoryEnum.schoolTuition:
        return TablerIcons.school;
      case CategoryEnum.personalCare:
        return TablerIcons.user;
      case CategoryEnum.familySupport:
        return TablerIcons.users;
      case CategoryEnum.gifts:
        return TablerIcons.gift;

      // 🐶 Pet Care
      case CategoryEnum.petFood:
        return TablerIcons.bone;
      case CategoryEnum.vetVisits:
        return TablerIcons.first_aid_kit;
      case CategoryEnum.petSupplies:
        return TablerIcons.paw;
      case CategoryEnum.grooming:
        return TablerIcons.scissors;

      // 🧭 Donations & Charitable Giving
      case CategoryEnum.tithes:
        return TablerIcons.hand_finger;
      case CategoryEnum.churchCharityDonations:
        return TablerIcons.heart_handshake;
      case CategoryEnum.fundraisers:
        return TablerIcons.pig_money;
      case CategoryEnum.communitySupport:
        return TablerIcons.users;

      // ✈ Travel
      case CategoryEnum.flights:
        return TablerIcons.plane;
      case CategoryEnum.hotels:
        return TablerIcons.bed;
      case CategoryEnum.carRentals:
        return TablerIcons.car;
      case CategoryEnum.travelDining:
        return TablerIcons.hotel_service;
      case CategoryEnum.travelSpending:
        return TablerIcons.file;

      // 🧾 Business Expenses
      case CategoryEnum.officeSupplies:
        return TablerIcons.clipboard;
      case CategoryEnum.businessTravel:
        return TablerIcons.briefcase;
      case CategoryEnum.toolsSoftware:
        return TablerIcons.tools;
      case CategoryEnum.marketingAds:
        return TablerIcons.bulldozer;
      case CategoryEnum.professionalServices:
        return TablerIcons.building;

      // 🎯 Goals & Savings
      case CategoryEnum.emergencyFund:
        return TablerIcons.shield;
      case CategoryEnum.goalSavings:
        return TablerIcons.target;
      case CategoryEnum.sinkingFunds:
        return TablerIcons.pig_money;
      case CategoryEnum.vacationSavings:
        return TablerIcons.plane;
      case CategoryEnum.homeSavings:
        return TablerIcons.home;

      // 📈 Investments
      case CategoryEnum.crypto:
        return TablerIcons.currency_bitcoin;
      case CategoryEnum.stocks:
        return TablerIcons.chart_candle;
      case CategoryEnum.bonds:
        return TablerIcons.certificate;
      case CategoryEnum.retirementContributions:
        return TablerIcons.pig_money;
      case CategoryEnum.investmentFees:
        return TablerIcons.percentage;

      // 📦 Other / Uncategorized
      case CategoryEnum.otherUncategorized:
        return TablerIcons.help;
    }
  }

  Color get color {
    switch (this) {
      // 🏠 Home & Utilities - Blue tones
      case CategoryEnum.rent:
        return const Color(0xFF3B82F6);
      case CategoryEnum.mortgage:
        return const Color(0xFF1D4ED8);
      case CategoryEnum.electricity:
        return const Color(0xFF60A5FA);
      case CategoryEnum.waterSewer:
        return const Color(0xFF0EA5E9);
      case CategoryEnum.internet:
        return const Color(0xFF0284C7);
      case CategoryEnum.homeSecurity:
        return const Color(0xFF0369A1);
      case CategoryEnum.homeMaintenance:
        return const Color(0xFF075985);
      case CategoryEnum.gasPropane:
        return const Color(0xFF0C4A6E);

      // 🍽 Food & Dining - Green tones
      case CategoryEnum.groceries:
        return const Color(0xFF10B981);
      case CategoryEnum.restaurants:
        return const Color(0xFF059669);
      case CategoryEnum.fastFood:
        return const Color(0xFF047857);
      case CategoryEnum.coffeeShops:
        return const Color(0xFF065F46);
      case CategoryEnum.delivery:
        return const Color(0xFF064E3B);

      // 🚗 Transportation & Auto - Orange tones
      case CategoryEnum.gasFuel:
        return const Color(0xFFF59E0B);
      case CategoryEnum.carPayment:
        return const Color(0xFFD97706);
      case CategoryEnum.carInsurance:
        return const Color(0xFFB45309);
      case CategoryEnum.vehicleMaintenance:
        return const Color(0xFF92400E);
      case CategoryEnum.taxiBusRideshare:
        return const Color(0xFF78350F);
      case CategoryEnum.parking:
        return const Color(0xFF451A03);

      // 📱 Bills & Subscriptions - Purple tones
      case CategoryEnum.phone:
        return const Color(0xFF8B5CF6);
      case CategoryEnum.streamingServices:
        return const Color(0xFF7C3AED);
      case CategoryEnum.cloudStorage:
        return const Color(0xFF6D28D9);
      case CategoryEnum.softwareAppSubscriptions:
        return const Color(0xFF5B21B6);
      case CategoryEnum.insurance:
        return const Color(0xFF4C1D95);
      case CategoryEnum.memberships:
        return const Color(0xFF3730A3);

      // 💰 Income - Emerald tones
      case CategoryEnum.salary:
        return const Color(0xFF34D399);
      case CategoryEnum.tips:
        return const Color(0xFF10B981);
      case CategoryEnum.sideHustle:
        return const Color(0xFF059669);
      case CategoryEnum.businessIncome:
        return const Color(0xFF047857);
      case CategoryEnum.refundsReimbursements:
        return const Color(0xFF065F46);
      case CategoryEnum.giftsReceived:
        return const Color(0xFF064E3B);

      // 💳 Finance & Fees - Red tones
      case CategoryEnum.bankFees:
        return const Color(0xFFEF4444);
      case CategoryEnum.creditCardInterest:
        return const Color(0xFFDC2626);
      case CategoryEnum.lateFees:
        return const Color(0xFFB91C1C);
      case CategoryEnum.loanPayments:
        return const Color(0xFF991B1B);
      case CategoryEnum.transfersInternal:
        return const Color(0xFF7F1D1D);

      // 🛍 Shopping - Pink tones
      case CategoryEnum.clothing:
        return const Color(0xFFEC4899);
      case CategoryEnum.electronics:
        return const Color(0xFFDB2777);
      case CategoryEnum.householdItems:
        return const Color(0xFFBE185D);
      case CategoryEnum.onlineShopping:
        return const Color(0xFF9D174D);
      case CategoryEnum.beautyPersonalCare:
        return const Color(0xFF831843);

      // ❤ Health & Wellness - Rose tones
      case CategoryEnum.doctor:
        return const Color(0xFFF43F5E);
      case CategoryEnum.pharmacy:
        return const Color(0xFFE11D48);
      case CategoryEnum.dental:
        return const Color(0xFFBE123C);
      case CategoryEnum.vision:
        return const Color(0xFF9F1239);
      case CategoryEnum.gymFitness:
        return const Color(0xFF881337);
      case CategoryEnum.healthInsurance:
        return const Color(0xFF4C0519);

      // 🎉 Entertainment & Leisure - Yellow tones
      case CategoryEnum.movies:
        return const Color(0xFFFBBF24);
      case CategoryEnum.events:
        return const Color(0xFFF59E0B);
      case CategoryEnum.gaming:
        return const Color(0xFFD97706);
      case CategoryEnum.hobbies:
        return const Color(0xFFB45309);
      case CategoryEnum.nightlife:
        return const Color(0xFF92400E);

      // 👨‍👩‍👧 Family & Personal - Cyan tones
      case CategoryEnum.childcare:
        return const Color(0xFF06B6D4);
      case CategoryEnum.schoolTuition:
        return const Color(0xFF0891B2);
      case CategoryEnum.personalCare:
        return const Color(0xFF0E7490);
      case CategoryEnum.familySupport:
        return const Color(0xFF155E75);
      case CategoryEnum.gifts:
        return const Color(0xFF164E63);

      // 🐶 Pet Care - Lime tones
      case CategoryEnum.petFood:
        return const Color(0xFF84CC16);
      case CategoryEnum.vetVisits:
        return const Color(0xFF65A30D);
      case CategoryEnum.petSupplies:
        return const Color(0xFF4D7C0F);
      case CategoryEnum.grooming:
        return const Color(0xFF3F6212);

      // 🧭 Donations & Charitable Giving - Violet tones
      case CategoryEnum.tithes:
        return const Color(0xFFA855F7);
      case CategoryEnum.churchCharityDonations:
        return const Color(0xFF9333EA);
      case CategoryEnum.fundraisers:
        return const Color(0xFF7C22D6);
      case CategoryEnum.communitySupport:
        return const Color(0xFF6B21A8);

      // ✈ Travel - Sky tones
      case CategoryEnum.flights:
        return const Color(0xFF0EA5E9);
      case CategoryEnum.hotels:
        return const Color(0xFF0284C7);
      case CategoryEnum.carRentals:
        return const Color(0xFF0369A1);
      case CategoryEnum.travelDining:
        return const Color(0xFF075985);
      case CategoryEnum.travelSpending:
        return const Color(0xFF0C4A6E);

      // 🧾 Business Expenses - Stone tones
      case CategoryEnum.officeSupplies:
        return const Color(0xFF78716C);
      case CategoryEnum.businessTravel:
        return const Color(0xFF57534E);
      case CategoryEnum.toolsSoftware:
        return const Color(0xFF44403C);
      case CategoryEnum.marketingAds:
        return const Color(0xFF292524);
      case CategoryEnum.professionalServices:
        return const Color(0xFF1C1917);

      // 🎯 Goals & Savings - Emerald tones
      case CategoryEnum.emergencyFund:
        return const Color(0xFF10B981);
      case CategoryEnum.goalSavings:
        return const Color(0xFF059669);
      case CategoryEnum.sinkingFunds:
        return const Color(0xFF047857);
      case CategoryEnum.vacationSavings:
        return const Color(0xFF065F46);
      case CategoryEnum.homeSavings:
        return const Color(0xFF064E3B);

      // 📈 Investments - Amber tones
      case CategoryEnum.crypto:
        return const Color(0xFFF59E0B);
      case CategoryEnum.stocks:
        return const Color(0xFFD97706);
      case CategoryEnum.bonds:
        return const Color(0xFFB45309);
      case CategoryEnum.retirementContributions:
        return const Color(0xFF92400E);
      case CategoryEnum.investmentFees:
        return const Color(0xFF78350F);

      // 📦 Other / Uncategorized - Gray tones
      case CategoryEnum.otherUncategorized:
        return const Color(0xFF6B7280);
    }
  }
}

enum AnimationTriggerEnum {
  onPageLoad,
  onActionTrigger,
}

enum ReoccurOption {
  none,
  weekly,
  biweekly,
  monthly;

  static ReoccurOption fromString(String? value) {
    switch (value) {
      case 'None':
        return ReoccurOption.none;
      case 'Weekly':
        return ReoccurOption.weekly;
      case 'Biweekly':
        return ReoccurOption.biweekly;
      case 'Monthly':
        return ReoccurOption.monthly;
      default:
        return ReoccurOption.none;
    }
  }

  String title() {
    switch (this) {
      case ReoccurOption.none:
        return 'None';
      case ReoccurOption.weekly:
        return 'Weekly';
      case ReoccurOption.biweekly:
        return 'Biweekly';
      case ReoccurOption.monthly:
        return 'Monthly';
    }
  }
}

enum SigninTypeEnum {
  email,
  google,
  apple;

  static SigninTypeEnum fromString(String? value) {
    switch (value) {
      case 'email':
        return SigninTypeEnum.email;
      case 'google':
        return SigninTypeEnum.google;
      case 'apple':
        return SigninTypeEnum.apple;
      default:
        return SigninTypeEnum.email;
    }
  }
}

enum FilterEnum {
  categories,
  accounts,
  transactionType,
  reoccur;

  String title() {
    switch (this) {
      case FilterEnum.categories:
        return 'Categories';
      case FilterEnum.accounts:
        return 'Accounts';
      case FilterEnum.transactionType:
        return 'Transaction Type';
      case FilterEnum.reoccur:
        return 'Reoccur';
    }
  }
}

enum AccountFilterEnum {
  categories,
  transactionType,
  reoccur;

  String title() {
    switch (this) {
      case AccountFilterEnum.categories:
        return 'Categories';

      case AccountFilterEnum.transactionType:
        return 'Transaction Type';
      case AccountFilterEnum.reoccur:
        return 'Reoccur';
    }
  }
}

enum GoalStatusEnum {
  active,
  archive,
  completed;

  static GoalStatusEnum fromString(String? value) {
    switch (value) {
      case 'active':
        return GoalStatusEnum.active;
      case 'archive':
        return GoalStatusEnum.archive;
      case 'completed':
        return GoalStatusEnum.completed;
      default:
        return GoalStatusEnum.active;
    }
  }

  String title() {
    switch (this) {
      case GoalStatusEnum.active:
        return 'Active';
      case GoalStatusEnum.archive:
        return 'Archive';
      case GoalStatusEnum.completed:
        return 'Completed';
    }
  }
}

enum GoalTypeEnum {
  general,
  vacation,
  emergency;

  static GoalTypeEnum fromString(String? value) {
    switch (value) {
      case 'general':
        return GoalTypeEnum.general;
      case 'vacation':
        return GoalTypeEnum.vacation;
      case 'emergency':
        return GoalTypeEnum.emergency;
      default:
        return GoalTypeEnum.general;
    }
  }

  String title() {
    switch (this) {
      case GoalTypeEnum.general:
        return 'General';
      case GoalTypeEnum.vacation:
        return 'Vacation';
      case GoalTypeEnum.emergency:
        return 'Emergency';
    }
  }

}
