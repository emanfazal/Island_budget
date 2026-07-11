import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/provider/calender_date_select_provider.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/add_transactions/domain/usecases/get_transaction.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class AccountDetailProvider extends ChangeNotifier {
  AccountModel? account;
  void setAccount(AccountModel value) {
    account = value;
    notifyListeners();
  }

  List<TransactionModel> transactions = [];
  List<TransactionModel> dailtTransactions = [];

  num income = 0;
  num expense = 0;
  int totalFilters = 0;
  AccountFilterEnum filter = AccountFilterEnum.categories;

  void selectFilter(AccountFilterEnum value) {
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

  void clearAllFilters(BuildContext context) {
    final calProvider = Provider.of<CalenderDateSelectProvider>(context, listen: false);
    selectedCategories.clear();
    selectedTransactionTypes.clear();
    selectedReoccurOptions.clear();
    totalFilters = 0;
    getAccountTransactions(calProvider.selectedDate ?? DateTime.now());
    notifyListeners();
  }

  Future<void> getAccountTransactions(DateTime date) async {
    dailtTransactions.clear();  // Clear previous transactions
    print("Fetching transactions for account: ${account?.id}");

    try {
      final getAccountsUsecase = sl<GetTransactionUsecase>();
      final output = await getAccountsUsecase(GetTransactionUsecaseInput(filters: [
        // Filters for userId, date, accountId, etc.
      ]));
      transactions = output.transactions;  // Set transactions
      dailtTransactions = transactions
          .where((element) =>
      element.date!.toDate().day == date.day &&
          element.date!.toDate().month == date.month &&
          element.date!.toDate().year == date.year)
          .toList();  // Filter by selected date

      print("Filtered daily transactions: ${dailtTransactions.length}"); // Debugging line
      notifyListeners();  // Notify listeners after data is fetched

    } on MessageException {
      rethrow;
    }
  }
  List<TransactionModel> get filteredDailyTransactions {
    return dailtTransactions.where((tx) {
      // Category filter
      if (selectedCategories.isNotEmpty &&
          !selectedCategories.contains(tx.category)) {
        return false;
      }

      // Transaction type filter
      if (selectedTransactionTypes.isNotEmpty &&
          !selectedTransactionTypes.contains(tx.transactionType)) {
        return false;
      }

      // Reoccur filter
      if (selectedReoccurOptions.isNotEmpty &&
          !selectedReoccurOptions.contains(tx.reoccurOption)) {
        return false;
      }

      return true;
    }).toList();
  }

}
