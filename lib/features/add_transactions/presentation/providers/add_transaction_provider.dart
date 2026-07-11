import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/add_budget/domain/models/budget_model.dart';
import 'package:spender/features/add_budget/domain/usecases/get_budgets.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/add_transactions/domain/usecases/add_transaction.dart';
import 'package:spender/features/add_transactions/domain/usecases/delete_transaction.dart';
import 'package:spender/features/add_transactions/domain/usecases/get_transaction.dart';
import 'package:spender/features/add_transactions/domain/usecases/update_transaction.dart';
import 'package:spender/features/add_transactions/presentation/bottomsheets/amount_bottom_sheet.dart';
import 'package:spender/features/profile/presentation/bottom_sheets/image_source_bottomsheet.dart';
import 'package:spender/features/profile/presentation/providers/profile_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/ocr/receipt_parser.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/toast/toast.dart';

class AddTransactionProvider extends ChangeNotifier {
  void setValues(
      {required BuildContext context, required TransactionModel transaction}) {
    final accountProvider =
    Provider.of<AddAccountProvider>(context, listen: false);
    selectedAccount = accountProvider.accounts
        .firstWhere((element) => element.id == transaction.accountId);
    seletcedTrabsactionType = transaction.transactionType!;
    amount = transaction.amount!;
    selectedCategory = transaction.category!;
    note = transaction.note!;
    selectedDate = transaction.date!.toDate();
    selectedReoccurOption = transaction.reoccurOption!;
    notifyListeners();
  }

  TransactionTypeEnum seletcedTrabsactionType = TransactionTypeEnum.income;

  void setTransactionType(TransactionTypeEnum type) {
    seletcedTrabsactionType = type;
    notifyListeners();
  }

  bool isSelectedType(TransactionTypeEnum type) {
    return seletcedTrabsactionType == type;
  }

  /// selection of account
  AccountModel? selectedAccount;

  void selectAccount(AccountModel account) {
    selectedAccount = account;
    notifyListeners();
  }

  /// selection of amount
  double amount = 0.0;

  void setAmount(double amount) {
    this.amount = amount;
    notifyListeners();
  }

  /// selection of category name
  CategoryEnum? selectedCategory;

  void selectCategory(CategoryEnum value) {
    selectedCategory = value;
    notifyListeners();
  }

  /// selection of note
  String? note;

  void setNote(String note) {
    this.note = note;
    notifyListeners();
  }

  /// selection of date
  DateTime? selectedDate;

  void selectDate(DateTime date) {
    selectedDate = DateTime(date.year, date.month, date.day);
    notifyListeners();
  }

  /// selection of reminder
  // TimeOfDay? selectedReminder;

  // void selectReminder(TimeOfDay date) {
  //   selectedReminder = date;
  //   notifyListeners();
  // }

  /// reoccur oprion
  ReoccurOption selectedReoccurOption = ReoccurOption.none;

  void selectReoccurOption(ReoccurOption value) {
    selectedReoccurOption = value;
    notifyListeners();
  }

  /// add account to firebase
  Future<void> addTransaction(BuildContext context) async {
    try {
      TransactionModel transaction = TransactionModel(
        userId: FirebaseAuth.instance.currentUser?.uid,
        transactionType: seletcedTrabsactionType,
        accountId: selectedAccount?.id,
        amount: amount,
        category: selectedCategory,
        note: note,
        date: selectedDate != null ? Timestamp.fromDate(selectedDate!) : null,
        createdAt: Timestamp.now(),
        reoccurOption: selectedReoccurOption,
      );
      final addAccountUsecase = sl<AddTransactionUsecase>();
      await addAccountUsecase(
          AddTransactionUsecaseInput(transaction: transaction));

      await getTransactions();
      if (!context.mounted) return;
      final accountProvider =
      Provider.of<AddAccountProvider>(context, listen: false);
      final updatedAccount = selectedAccount?.copyWith(
          balance: seletcedTrabsactionType == TransactionTypeEnum.income
              ? selectedAccount!.balance! + amount
              : selectedAccount!.balance! - amount);
      await accountProvider.updateAccount(account: updatedAccount!);
      if (!context.mounted) return;
      final profileProvider =
      Provider.of<ProfileProvider>(context, listen: false);
      await profileProvider.applyStreakDecayIfNeeded(context);
      final now = DateTime.now();
      if (profileProvider.user!.lastStreakUpdate?.toDate() !=
          DateTime(now.year, now.month, now.day)) {
        profileProvider.updateProfile(
          context: context,
          value: profileProvider.user!.copyWith(
            streak: (profileProvider.user!.streak ?? 0) + 1,
            lastStreakUpdate: Timestamp.fromDate(
              DateTime(now.year, now.month, now.day),
            ),
          ),
        );
      }
      cleaValues();
    } on MessageException {
      rethrow;
    }
  }

  /// update transaction
  Future<void> updateTransaction({
    required BuildContext context,
    required String transactionId,
  }) async {
    try {
      TransactionModel transaction = TransactionModel(
        id: transactionId,
        userId: FirebaseAuth.instance.currentUser?.uid,
        transactionType: seletcedTrabsactionType,
        accountId: selectedAccount?.id,
        amount: amount,
        category: selectedCategory,
        note: note,
        date: selectedDate != null ? Timestamp.fromDate(selectedDate!) : null,
        reoccurOption: selectedReoccurOption,
      );
      final updateTransactionUsecase = sl<UpdateTransactionUsecase>();
      await updateTransactionUsecase(
          UpdateTransactionUsecaseInput(transactionModel: transaction));
      await getTransactions();
      if (!context.mounted) return;
      final accountProvider =
      Provider.of<AddAccountProvider>(context, listen: false);
      final updatedAccount = selectedAccount?.copyWith(
          balance: seletcedTrabsactionType == TransactionTypeEnum.income
              ? selectedAccount!.balance! + amount
              : selectedAccount!.balance! - amount);
      await accountProvider.updateAccount(account: updatedAccount!);
      if (!context.mounted) return;
      cleaValues();
    } on MessageException {
      rethrow;
    }
  }

  Future<void> deleteTransaction(
      {required BuildContext context,
        required TransactionModel transaction}) async {
    try {
      final deleteTransactionUsecase = sl<DeleteTransactionUsecase>();
      await deleteTransactionUsecase(
          DeleteTransactionUsecaseInput(transactionId: transaction.id!));
      await getTransactions();
      if (!context.mounted) return;
      final accountProvider =
      Provider.of<AddAccountProvider>(context, listen: false);
      AccountModel? reletadAccount = accountProvider.accounts.firstWhere(
            (element) => element.id == transaction.accountId,
      );
      final updatedAccount = reletadAccount.copyWith(
          balance: transaction.transactionType == TransactionTypeEnum.income
              ? reletadAccount.balance! - transaction.amount!
              : reletadAccount.balance! + transaction.amount!);
      await accountProvider.updateAccount(account: updatedAccount);
      cleaValues();
    } on MessageException {
      rethrow;
    }
  }

  /// get accounts
  List<TransactionModel> _transactions = [];
  List<TransactionModel> get transactions => _transactions;
  List<TransactionModel> dailyTransactions = [];

  num income = 0;
  num expense = 0;
  int totalFilters = 0;
  FilterEnum filter = FilterEnum.categories;
  void selectFilter(FilterEnum value) {
    filter = value;
    notifyListeners();
  }

  List<CategoryEnum> selectedCategories = [];
  void toggleCategory(CategoryEnum category) {
    if (selectedCategories.contains(category)) {
      selectedCategories.remove(category);
      totalFilters--;
    } else {
      selectedCategories.add(category);
      totalFilters++;
    }
    notifyListeners();
  }

  List<TransactionTypeEnum> selectedTransactionTypes = [];
  void toggleTransactionType(TransactionTypeEnum type) {
    if (selectedTransactionTypes.contains(type)) {
      selectedTransactionTypes.remove(type);
      totalFilters--;
    } else {
      selectedTransactionTypes.add(type);
      totalFilters++;
    }
    notifyListeners();
  }

  List<ReoccurOption> selectedReoccurOptions = [];
  void toggleReoccurOption(ReoccurOption type) {
    if (selectedReoccurOptions.contains(type)) {
      selectedReoccurOptions.remove(type);
      totalFilters--;
    } else {
      selectedReoccurOptions.add(type);
      totalFilters++;
    }
    notifyListeners();
  }

  List<AccountModel> selectedAccounts = [];
  void toggleAccount(AccountModel value) {
    if (selectedAccounts.any((account) => value.id == account.id)) {
      selectedAccounts.removeWhere((account) => account.id == value.id);
      totalFilters--;
    } else {
      selectedAccounts.add(value);
      totalFilters++;
    }
    notifyListeners();
  }

  void clearAllFilters() {
    selectedCategories.clear();
    selectedTransactionTypes.clear();
    selectedReoccurOptions.clear();
    selectedAccounts.clear();
    totalFilters = 0;
    getTransactions();
    notifyListeners();
  }

  Future<void> getTransactions({DateTime? date}) async {
    try {
      dailyTransactions.clear();
      _transactions.clear();

      final getAccountsUsecase = sl<GetTransactionUsecase>();
      final output =
      await getAccountsUsecase(GetTransactionUsecaseInput(filters: [
        QueryFilterModel(
            field: "userId",
            operator: "isEqualTo",
            value: FirebaseAuth.instance.currentUser?.uid),
        if (date != null)
          QueryFilterModel(
            field: "date",
            operator: "isGreaterThanOrEqualTo",
            value: Timestamp.fromDate(DateTime(date.year, date.month)),
          ),
        if (date != null)
          QueryFilterModel(
            field: "date",
            operator: "isLessThan",
            value: Timestamp.fromDate(DateTime(date.year, date.month + 1)),
          ),
        if (selectedAccounts.isNotEmpty)
          QueryFilterModel(
              field: "accountId",
              operator: "whereIn",
              value: selectedAccounts.map((e) => e.id).toList()),
        if (selectedCategories.isNotEmpty)
          QueryFilterModel(
              field: "category",
              operator: "whereIn",
              value: selectedCategories
                  .map((e) => e.title().toLowerCase())
                  .toList()),
        if (selectedTransactionTypes.isNotEmpty)
          QueryFilterModel(
              field: "transactionType",
              operator: "whereIn",
              value: selectedTransactionTypes.map((e) => e.title()).toList()),
        if (selectedReoccurOptions.isNotEmpty)
          QueryFilterModel(
            field: "reoccurOption",
            operator: "whereIn",
            value: selectedReoccurOptions.map((e) => e.title()).toList(),
          )
      ]));
      _transactions = output.transactions;
      dailyTransactions = _transactions;
      notifyListeners();
      income = _transactions
          .where((element) =>
      element.transactionType == TransactionTypeEnum.income)
          .fold(0, (previousValue, element) => previousValue + element.amount!);
      expense = _transactions
          .where((element) =>
      element.transactionType != TransactionTypeEnum.income)
          .fold(0, (previousValue, element) => previousValue + element.amount!);
      await getBudget(date);
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  void filterDailyTransaction({DateTime? date}) {
    dailyTransactions = _transactions
        .where((element) =>
    element.date?.toDate().year == (date?.year) &&
        element.date?.toDate().month == (date?.month) &&
        element.date?.toDate().day == (date?.day))
        .toList();
    notifyListeners();
  }

  BudgetModel? budget;
  Future<void> getBudget(DateTime? date) async {
    try {
      final getSplitsUsecase = sl<GetBudgetsUsecase>();
      final output = await getSplitsUsecase(
        GetBudgetsUsecaseInput(
          filters: [
            QueryFilterModel(
                field: "userId",
                operator: "isEqualTo",
                value: FirebaseAuth.instance.currentUser?.uid),
            QueryFilterModel(
                field: "budgetMonth",
                operator: "isEqualTo",
                value: DateFormat("yyyy-MM").format(date ?? DateTime.now())),
          ],
        ),
      );
      budget = output.budgets.first;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  void cleaValues() {
    selectedAccount = null;
    amount = 0.0;
    selectedCategory = null;
    note = null;
    selectedDate = null;
    // selectedReminder = null;
    notifyListeners();
  }

  Future<String> scanReceiptWithGoogleVision(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    final base64Image = base64Encode(bytes);

    final url =
        "https://vision.googleapis.com/v1/images:annotate?key=AIzaSyDnO8PW0xZjC-rAwfyxGccGbF6UoumYHzs";

    final body = {
      "requests": [
        {
          "image": {"content": base64Image},
          "features": [
            {"type": "TEXT_DETECTION"}
          ]
        }
      ]
    };

    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (response.statusCode != 200) {
      throw "Failed to read receipt: ${response.body}";
    }

    final json = jsonDecode(response.body);
    // ignore: avoid_dynamic_calls
    final text = json["responses"][0]["fullTextAnnotation"]?["text"] ?? "";
    log(text);
    return text;
  }

  final picker = ImagePicker();
  Future<void> getReceipt(BuildContext context) async {
    ImageSource? mediaSource = await imageSourceBottomSheet(context);
    if (mediaSource == null) return;

    final pickedFile = await picker.pickImage(
      source: mediaSource,
      imageQuality: 50,
    );
    if (pickedFile == null) return;

    final rawText = await scanReceiptWithGoogleVision(File(pickedFile.path));

    // Parse receipt with deterministic parser
    final receipt = ReceiptParser().parse(rawText);

    log('Parsed Receipt: $receipt');

    // Set date
    if (receipt.transactionDate != null) {
      selectDate(receipt.transactionDate!);
    }

    // Set merchant/note
    final noteText = StringBuffer();
    if (receipt.merchantName.isNotEmpty) {
      noteText.write(receipt.merchantName);
    }
    setNote(noteText.isEmpty ? 'OCR Scan' : noteText.toString());

    if (receipt.totalAmount == null) {
      await showDialog<void>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Couldn’t find the receipt total'),
            content: const Text(
              'This receipt doesn’t clearly show a total. Please enter it manually.',
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  Navigator.of(dialogContext).pop();
                  final theme =
                      Provider.of<ThemeProvider>(context, listen: false).colors;
                  await showModalBottomSheet<void>(
                    backgroundColor: theme.secondaryBackground,
                    context: context,
                    builder: (context) => AmountBottomSheet(
                      onAmountSelected: (amount) {
                        setAmount(amount);
                      },
                    ),
                  );
                },
                child: const Text('Enter total'),
              ),
            ],
          );
        },
      );
      notifyListeners();
      return;
    }

    // Set amount
    setAmount(receipt.totalAmount!);

    if (!receipt.isAutoSavable) {
      await showDialog<void>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Please confirm the total'),
            content: const Text(
              'We found an amount, but a quick check helps keep things accurate.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Confirm'),
              ),
              TextButton(
                onPressed: () async {
                  Navigator.of(dialogContext).pop();
                  final theme =
                      Provider.of<ThemeProvider>(context, listen: false).colors;
                  await showModalBottomSheet<void>(
                    backgroundColor: theme.secondaryBackground,
                    context: context,
                    builder: (context) => AmountBottomSheet(
                      onAmountSelected: (amount) {
                        setAmount(amount);
                      },
                      amount: amount.toString(),
                    ),
                  );
                },
                child: const Text('Edit'),
              ),
            ],
          );
        },
      );
      notifyListeners();
      return;
    }

    await addTransaction(context);
    showToast(
      msg:
      'Receipt total added\nWe’ve filled in the amount from your receipt.\nYou can edit it anytime.',
      color: Theme.of(context).colorScheme.primary,
    );
    notifyListeners();
  }
}

// import 'dart:convert';
// import 'dart:developer';
// import 'dart:io';
//
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import 'package:spender/features/add_account/domain/models/account_model.dart';
// import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
// import 'package:spender/features/add_budget/domain/models/budget_model.dart';
// import 'package:spender/features/add_budget/domain/usecases/get_budgets.dart';
// import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
// import 'package:spender/features/add_transactions/domain/usecases/add_transaction.dart';
// import 'package:spender/features/add_transactions/domain/usecases/delete_transaction.dart';
// import 'package:spender/features/add_transactions/domain/usecases/get_transaction.dart';
// import 'package:spender/features/add_transactions/domain/usecases/update_transaction.dart';
// import 'package:spender/features/profile/presentation/bottom_sheets/image_source_bottomsheet.dart';
// import 'package:spender/features/profile/presentation/providers/profile_provider.dart';
// import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
// import 'package:spender/util/di/di.dart';
// import 'package:spender/util/enums/app_enums.dart';
// import 'package:spender/util/exceptions/message_exception.dart';
// import 'package:spender/util/ocr/reciept_reader.dart';
//
// class AddTransactionProvider extends ChangeNotifier {
//   void setValues(
//       {required BuildContext context, required TransactionModel transaction}) {
//     final accountProvider =
//         Provider.of<AddAccountProvider>(context, listen: false);
//     selectedAccount = accountProvider.accounts
//         .firstWhere((element) => element.id == transaction.accountId);
//     seletcedTrabsactionType = transaction.transactionType!;
//     amount = transaction.amount!;
//     selectedCategory = transaction.category!;
//     note = transaction.note!;
//     selectedDate = transaction.date!.toDate();
//     selectedReoccurOption = transaction.reoccurOption!;
//     notifyListeners();
//   }
//
//   TransactionTypeEnum seletcedTrabsactionType = TransactionTypeEnum.income;
//
//   void setTransactionType(TransactionTypeEnum type) {
//     seletcedTrabsactionType = type;
//     notifyListeners();
//   }
//
//   bool isSelectedType(TransactionTypeEnum type) {
//     return seletcedTrabsactionType == type;
//   }
//
//   /// selection of account
//   AccountModel? selectedAccount;
//
//   void selectAccount(AccountModel account) {
//     selectedAccount = account;
//     notifyListeners();
//   }
//
//   /// selection of amount
//   double amount = 0.0;
//
//   void setAmount(double amount) {
//     this.amount = amount;
//     notifyListeners();
//   }
//
//   /// selection of category name
//   CategoryEnum? selectedCategory;
//
//   void selectCategory(CategoryEnum value) {
//     selectedCategory = value;
//     notifyListeners();
//   }
//
//   /// selection of note
//   String? note;
//
//   void setNote(String note) {
//     this.note = note;
//     notifyListeners();
//   }
//
//   /// selection of date
//   DateTime? selectedDate;
//
//   void selectDate(DateTime date) {
//     selectedDate = DateTime(date.year, date.month, date.day);
//     notifyListeners();
//   }
//
//   /// selection of reminder
//   // TimeOfDay? selectedReminder;
//
//   // void selectReminder(TimeOfDay date) {
//   //   selectedReminder = date;
//   //   notifyListeners();
//   // }
//
//   /// reoccur oprion
//   ReoccurOption selectedReoccurOption = ReoccurOption.none;
//
//   void selectReoccurOption(ReoccurOption value) {
//     selectedReoccurOption = value;
//     notifyListeners();
//   }
//
//   /// add account to firebase
//   Future<void> addTransaction(BuildContext context) async {
//     try {
//       TransactionModel transaction = TransactionModel(
//         userId: FirebaseAuth.instance.currentUser?.uid,
//         transactionType: seletcedTrabsactionType,
//         accountId: selectedAccount?.id,
//         amount: amount,
//         category: selectedCategory,
//         note: note,
//         date: selectedDate != null ? Timestamp.fromDate(selectedDate!) : null,
//         createdAt: Timestamp.now(),
//         reoccurOption: selectedReoccurOption,
//       );
//       final addAccountUsecase = sl<AddTransactionUsecase>();
//       await addAccountUsecase(
//           AddTransactionUsecaseInput(transaction: transaction));
//
//       await getTransactions();
//       if (!context.mounted) return;
//       final accountProvider =
//           Provider.of<AddAccountProvider>(context, listen: false);
//       final updatedAccount = selectedAccount?.copyWith(
//           balance: seletcedTrabsactionType == TransactionTypeEnum.income
//               ? selectedAccount!.balance! + amount
//               : selectedAccount!.balance! - amount);
//       await accountProvider.updateAccount(account: updatedAccount!);
//       if (!context.mounted) return;
//       final profileProvider =
//           Provider.of<ProfileProvider>(context, listen: false);
//       final now = DateTime.now();
//       if (profileProvider.user!.lastStreakUpdate?.toDate() !=
//           DateTime(now.year, now.month, now.day)) {
//         profileProvider.updateProfile(
//           context: context,
//           value: profileProvider.user!.copyWith(
//             streak: (profileProvider.user!.streak ?? 0) + 1,
//             lastStreakUpdate: Timestamp.fromDate(
//               DateTime(now.year, now.month, now.day),
//             ),
//           ),
//         );
//       }
//       cleaValues();
//     } on MessageException {
//       rethrow;
//     }
//   }
//
//   /// update transaction
//   Future<void> updateTransaction({
//     required BuildContext context,
//     required String transactionId,
//   }) async {
//     try {
//       TransactionModel transaction = TransactionModel(
//         id: transactionId,
//         userId: FirebaseAuth.instance.currentUser?.uid,
//         transactionType: seletcedTrabsactionType,
//         accountId: selectedAccount?.id,
//         amount: amount,
//         category: selectedCategory,
//         note: note,
//         date: selectedDate != null ? Timestamp.fromDate(selectedDate!) : null,
//         reoccurOption: selectedReoccurOption,
//       );
//       final updateTransactionUsecase = sl<UpdateTransactionUsecase>();
//       await updateTransactionUsecase(
//           UpdateTransactionUsecaseInput(transactionModel: transaction));
//       await getTransactions();
//       if (!context.mounted) return;
//       final accountProvider =
//           Provider.of<AddAccountProvider>(context, listen: false);
//       final updatedAccount = selectedAccount?.copyWith(
//           balance: seletcedTrabsactionType == TransactionTypeEnum.income
//               ? selectedAccount!.balance! + amount
//               : selectedAccount!.balance! - amount);
//       await accountProvider.updateAccount(account: updatedAccount!);
//       if (!context.mounted) return;
//       cleaValues();
//     } on MessageException {
//       rethrow;
//     }
//   }
//
//   Future<void> deleteTransaction(
//       {required BuildContext context,
//       required TransactionModel transaction}) async {
//     try {
//       final deleteTransactionUsecase = sl<DeleteTransactionUsecase>();
//       await deleteTransactionUsecase(
//           DeleteTransactionUsecaseInput(transactionId: transaction.id!));
//       await getTransactions();
//       if (!context.mounted) return;
//       final accountProvider =
//           Provider.of<AddAccountProvider>(context, listen: false);
//       AccountModel? reletadAccount = accountProvider.accounts.firstWhere(
//         (element) => element.id == transaction.accountId,
//       );
//       final updatedAccount = reletadAccount.copyWith(
//           balance: transaction.transactionType == TransactionTypeEnum.income
//               ? reletadAccount.balance! - transaction.amount!
//               : reletadAccount.balance! + transaction.amount!);
//       await accountProvider.updateAccount(account: updatedAccount);
//       cleaValues();
//     } on MessageException {
//       rethrow;
//     }
//   }
//
//   /// get accounts
//   List<TransactionModel> _transactions = [];
//   List<TransactionModel> get transactions => _transactions;
//   List<TransactionModel> dailyTransactions = [];
//
//   num income = 0;
//   num expense = 0;
//   int totalFilters = 0;
//   FilterEnum filter = FilterEnum.categories;
//   void selectFilter(FilterEnum value) {
//     filter = value;
//     notifyListeners();
//   }
//
//   List<CategoryEnum> selectedCategories = [];
//   void toggleCategory(CategoryEnum category) {
//     if (selectedCategories.contains(category)) {
//       selectedCategories.remove(category);
//       totalFilters--;
//     } else {
//       selectedCategories.add(category);
//       totalFilters++;
//     }
//     notifyListeners();
//   }
//
//   List<TransactionTypeEnum> selectedTransactionTypes = [];
//   void toggleTransactionType(TransactionTypeEnum type) {
//     if (selectedTransactionTypes.contains(type)) {
//       selectedTransactionTypes.remove(type);
//       totalFilters--;
//     } else {
//       selectedTransactionTypes.add(type);
//       totalFilters++;
//     }
//     notifyListeners();
//   }
//
//   List<ReoccurOption> selectedReoccurOptions = [];
//   void toggleReoccurOption(ReoccurOption type) {
//     if (selectedReoccurOptions.contains(type)) {
//       selectedReoccurOptions.remove(type);
//       totalFilters--;
//     } else {
//       selectedReoccurOptions.add(type);
//       totalFilters++;
//     }
//     notifyListeners();
//   }
//
//   List<AccountModel> selectedAccounts = [];
//   void toggleAccount(AccountModel value) {
//     if (selectedAccounts.any((account) => value.id == account.id)) {
//       selectedAccounts.removeWhere((account) => account.id == value.id);
//       totalFilters--;
//     } else {
//       selectedAccounts.add(value);
//       totalFilters++;
//     }
//     notifyListeners();
//   }
//
//   void clearAllFilters() {
//     selectedCategories.clear();
//     selectedTransactionTypes.clear();
//     selectedReoccurOptions.clear();
//     selectedAccounts.clear();
//     totalFilters = 0;
//     getTransactions();
//     notifyListeners();
//   }
//
//   Future<void> getTransactions({DateTime? date}) async {
//     try {
//       dailyTransactions.clear();
//       _transactions.clear();
//
//       final getAccountsUsecase = sl<GetTransactionUsecase>();
//       final output =
//           await getAccountsUsecase(GetTransactionUsecaseInput(filters: [
//         QueryFilterModel(
//             field: "userId",
//             operator: "isEqualTo",
//             value: FirebaseAuth.instance.currentUser?.uid),
//         if (date != null)
//           QueryFilterModel(
//             field: "date",
//             operator: "isGreaterThanOrEqualTo",
//             value: Timestamp.fromDate(DateTime(date.year, date.month)),
//           ),
//         if (date != null)
//           QueryFilterModel(
//             field: "date",
//             operator: "isLessThan",
//             value: Timestamp.fromDate(DateTime(date.year, date.month + 1)),
//           ),
//         if (selectedAccounts.isNotEmpty)
//           QueryFilterModel(
//               field: "accountId",
//               operator: "whereIn",
//               value: selectedAccounts.map((e) => e.id).toList()),
//         if (selectedCategories.isNotEmpty)
//           QueryFilterModel(
//               field: "category",
//               operator: "whereIn",
//               value: selectedCategories
//                   .map((e) => e.title().toLowerCase())
//                   .toList()),
//         if (selectedTransactionTypes.isNotEmpty)
//           QueryFilterModel(
//               field: "transactionType",
//               operator: "whereIn",
//               value: selectedTransactionTypes.map((e) => e.title()).toList()),
//         if (selectedReoccurOptions.isNotEmpty)
//           QueryFilterModel(
//             field: "reoccurOption",
//             operator: "whereIn",
//             value: selectedReoccurOptions.map((e) => e.title()).toList(),
//           )
//       ]));
//       _transactions = output.transactions;
//       dailyTransactions = _transactions;
//       notifyListeners();
//       income = _transactions
//           .where((element) =>
//               element.transactionType == TransactionTypeEnum.income)
//           .fold(0, (previousValue, element) => previousValue + element.amount!);
//       expense = _transactions
//           .where((element) =>
//               element.transactionType != TransactionTypeEnum.income)
//           .fold(0, (previousValue, element) => previousValue + element.amount!);
//       await getBudget(date);
//       notifyListeners();
//     } on MessageException {
//       rethrow;
//     }
//   }
//
//   void filterDailyTransaction({DateTime? date}) {
//     dailyTransactions = _transactions
//         .where((element) =>
//             element.date?.toDate().year == (date?.year) &&
//             element.date?.toDate().month == (date?.month) &&
//             element.date?.toDate().day == (date?.day))
//         .toList();
//     notifyListeners();
//   }
//
//   BudgetModel? budget;
//   Future<void> getBudget(DateTime? date) async {
//     try {
//       final getSplitsUsecase = sl<GetBudgetsUsecase>();
//       final output = await getSplitsUsecase(
//         GetBudgetsUsecaseInput(
//           filters: [
//             QueryFilterModel(
//                 field: "userId",
//                 operator: "isEqualTo",
//                 value: FirebaseAuth.instance.currentUser?.uid),
//             QueryFilterModel(
//                 field: "budgetMonth",
//                 operator: "isEqualTo",
//                 value: DateFormat("yyyy-MM").format(date ?? DateTime.now())),
//           ],
//         ),
//       );
//       budget = output.budgets.first;
//       notifyListeners();
//     } on MessageException {
//       rethrow;
//     }
//   }
//
//   void cleaValues() {
//     selectedAccount = null;
//     amount = 0.0;
//     selectedCategory = null;
//     note = null;
//     selectedDate = null;
//     // selectedReminder = null;
//     notifyListeners();
//   }
//
//   Future<String> scanReceiptWithGoogleVision(File imageFile) async {
//     final bytes = await imageFile.readAsBytes();
//     final base64Image = base64Encode(bytes);
//
//     final url =
//         "https://vision.googleapis.com/v1/images:annotate?key=AIzaSyDnO8PW0xZjC-rAwfyxGccGbF6UoumYHzs";
//
//     final body = {
//       "requests": [
//         {
//           "image": {"content": base64Image},
//           "features": [
//             {"type": "TEXT_DETECTION"}
//           ]
//         }
//       ]
//     };
//
//     final response = await http.post(
//       Uri.parse(url),
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode(body),
//     );
//
//     if (response.statusCode != 200) {
//       throw "Failed to read receipt: ${response.body}";
//     }
//
//     final json = jsonDecode(response.body);
//     // ignore: avoid_dynamic_calls
//     final text = json["responses"][0]["fullTextAnnotation"]?["text"] ?? "";
//     log(text);
//     return text;
//   }
//
//   final picker = ImagePicker();
//   Future<void> getReceipt(BuildContext context) async {
//     ImageSource? mediaSource = await imageSourceBottomSheet(context);
//     if (mediaSource == null) return;
//
//     final pickedFile = await picker.pickImage(
//       source: mediaSource,
//       imageQuality: 50,
//     );
//     if (pickedFile == null) return;
//
//     final rawText = await scanReceiptWithGoogleVision(File(pickedFile.path));
//
//     // Parse receipt with generic parser
//     final receipt = ReceiptParser.parseReceipt(rawText);
//
//     log('Parsed Receipt: $receipt');
//
//     // Set amount
//     if (receipt.amount != null) {
//       setAmount(receipt.amount!);
//     }
//
//     // Set date
//     if (receipt.date != null) {
//       selectDate(receipt.date!);
//     }
//
//     // Set merchant/note
//     final noteText = StringBuffer();
//     if (receipt.merchant != null) {
//       noteText.write(receipt.merchant);
//     }
//     if (receipt.invoiceNumber != null) {
//       if (noteText.isNotEmpty) noteText.write(' - ');
//       noteText.write('Invoice: ${receipt.invoiceNumber}');
//     }
//     setNote(noteText.isEmpty ? 'OCR Scan' : noteText.toString());
//     notifyListeners();
//   }
// }
