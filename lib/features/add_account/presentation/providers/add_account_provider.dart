import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/domain/usecases/add_account.dart';
import 'package:spender/features/add_account/domain/usecases/delete_account.dart';
import 'package:spender/features/add_account/domain/usecases/get_accounts.dart';
import 'package:spender/features/add_account/domain/usecases/update_account.dart';
import 'package:spender/features/add_transactions/domain/usecases/delete_transaction.dart';
import 'package:spender/features/add_transactions/domain/usecases/get_transaction.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class AddAccountProvider extends ChangeNotifier {
  void setValues(AccountModel account) {
    selectedCategory = account.category;
    selectedBankAccount = account.bankAccount;
    selectedDigitalWallet = account.digitalWallet;
    selectedAccountType = account.accountType;
    notifyListeners();
  }

  /// form steps
  int currentStep = 1;

  void goToNextStep() {
    if (currentStep < 4) currentStep++;
    notifyListeners();
  }

  void goToPreviousStep(BuildContext context) {
    if (currentStep > 1) {
      currentStep--;
      if (currentStep == 3 && selectedCategory == AccountCategoryEnum.digital) {
        selectedAccountType = null;
      }
      notifyListeners();
    } else {
      GoRouter.of(context).pop();
    }
  }

  /// selection of account category
  AccountCategoryEnum? selectedCategory;

  void selectCategory(AccountCategoryEnum value) {
    selectedCategory = value;
    currentStep = 2;
    notifyListeners();
  }

  /// selection of bank acocunt
  BankAccountEnum? selectedBankAccount;

  void selectBankAccount(BankAccountEnum value) {
    selectedBankAccount = value;
    goToNextStep();
    notifyListeners();
  }

  /// selection of digital wallet
  DigitalWalletEnum? selectedDigitalWallet;

  void selectDigitalWallet(DigitalWalletEnum value) {
    selectedDigitalWallet = value;
    goToNextStep();
    notifyListeners();
  }

  /// selection of account type
  AccountTypeEnum? selectedAccountType;

  void selectAccountType(AccountTypeEnum value) {
    selectedAccountType = value;
    goToNextStep();
    notifyListeners();
  }

  /// add account to firebase
  Future<void> addAccount({
    required String name,
    required String number,
    required String balance,
  }) async {
    try {
      AccountModel account = AccountModel(
        userId: FirebaseAuth.instance.currentUser?.uid,
        category: selectedCategory,
        bankAccount: selectedBankAccount,
        digitalWallet: selectedDigitalWallet,
        accountType: selectedAccountType,
        nickName: name,
        number: number,
        balance: balance.isEmpty ? 0.0 : double.tryParse(balance) ?? 0.0,
        createdAt: Timestamp.now(),
      );
      final addAccountUsecase = sl<AddAccountUsecase>();
      await addAccountUsecase(AddAccountUsecaseInput(account: account));
      await getAccounts();
      cleaValues();
    } on MessageException {
      rethrow;
    }
  }

  /// delete account
  Future<void> deleteAccount({
    required AccountModel account,
  }) async {
    try {
      final deleteAccountUsecase = sl<DeleteAccountUsecase>();
      await deleteAccountUsecase(
          DeleteAccountUsecaseInput(accountId: account.id!));

      /// get all transactions and delete them
      final getTransactionUsecase = sl<GetTransactionUsecase>();
      final output =
          await getTransactionUsecase(GetTransactionUsecaseInput(filters: [
        QueryFilterModel(
            field: "userId",
            operator: "isEqualTo",
            value: FirebaseAuth.instance.currentUser?.uid),
        QueryFilterModel(
            field: "accountId", operator: "isEqualTo", value: account.id),
      ]));

      for (var transaction in output.transactions) {
        final deleteTransactionUsecase = sl<DeleteTransactionUsecase>();
        await deleteTransactionUsecase(
            DeleteTransactionUsecaseInput(transactionId: transaction.id!));
      }
      await getAccounts();
      cleaValues();
    } on MessageException {
      rethrow;
    }
  }

  /// get accounts
  List<AccountModel> accounts = [];
  Future<void> getAccounts() async {
    try {
      final getAccountsUsecase = sl<GetAccountsUsecase>();
      final output = await getAccountsUsecase(GetAccountsUsecaseInput(filters: [
        QueryFilterModel(
            field: "userId",
            operator: "isEqualTo",
            value: FirebaseAuth.instance.currentUser?.uid)
      ]));
      accounts = output.accounts;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  Future<void> updateAccount({
    required AccountModel account,
  }) async {
    try {
      final addAccountUsecase = sl<UpdateAccountUsecase>();
      await addAccountUsecase(UpdateAccountUsecaseInput(account: account));
      await getAccounts();
      cleaValues();
    } on MessageException {
      rethrow;
    }
  }

  void cleaValues() {
    selectedCategory = null;
    selectedBankAccount = null;
    selectedDigitalWallet = null;
    selectedAccountType = null;
    currentStep = 1;
    notifyListeners();
  }
}
