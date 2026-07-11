import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:spender/features/add_account/domain/data/add_account_remote_datasource.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/domain/usecases/add_account.dart';
import 'package:spender/features/add_account/domain/usecases/delete_account.dart';
import 'package:spender/features/add_account/domain/usecases/get_accounts.dart';
import 'package:spender/features/add_account/domain/usecases/update_account.dart';
import 'package:spender/helpers/network_call_helper/network_call_helper.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/exceptions/message_exception.dart';

////********** END IMPORTS **********////

@LazySingleton(as: AddAccountRemoteDataSource)
class AddAccountRemoteDataSourceImp implements AddAccountRemoteDataSource {
  final Logger _logger;
  final NetworkCallHelper _networkCallHelper;

  AddAccountRemoteDataSourceImp({
    required Logger logger,
    required NetworkCallHelper networkCallHelper,
  })  : _logger = logger,
        _networkCallHelper = networkCallHelper;
  FirebaseFirestore firestore = FirebaseFirestore.instance;

////********** START METHODS **********////
  @override
  Future<AddAccountUsecaseOutput> addAccount(
      AddAccountUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "accounts",
        docIds: [],
        data: input.account.toJson(),
      );

      _logger.i("Added account response id: $response");
      return AddAccountUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [GetAccountsUsecaseInput] is received to [getAccounts] method as parameter
  /// [GetAccountsUsecaseOutput] is returned from [getAccounts] method
  @override
  Future<GetAccountsUsecaseOutput> getAccounts(
      GetAccountsUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.queryDocuments(
        collectionPath: firestore.collection("accounts"),
        filters: input.filters,
      );
      final docs = response.docs.map((e) => e.data()).toList();
      final accounts =
          docs.map((branch) => AccountModel.fromJson(branch)).toList();
      _logger.i("Get accounts response: $accounts");
      return GetAccountsUsecaseOutput(accounts: accounts);
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [UpdateAccountUsecaseInput] is received to [updateAccount] method as parameter
  /// [UpdateAccountUsecaseOutput] is returned from [updateAccount] method
  @override
  Future<UpdateAccountUsecaseOutput> updateAccount(
      UpdateAccountUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "accounts",
        docIds: [input.account.id!],
        data: input.account.toJson(),
        merge: true,
      );
      _logger.i("Updated account response id: $response");
      return UpdateAccountUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [DeleteAccountUsecaseInput] is received to [deleteAccount] method as parameter
  /// [DeleteAccountUsecaseOutput] is returned from [deleteAccount] method
  @override
  Future<DeleteAccountUsecaseOutput> deleteAccount(
      DeleteAccountUsecaseInput input) async {
    try {
      await _networkCallHelper.deleteDocument(
        collectionPath: "accounts",
        docIds: [input.accountId],
      );
      return DeleteAccountUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

////********** END METHODS **********////
}
