import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:spender/features/add_transactions/domain/data/add_transactions_remote_datasource.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/add_transactions/domain/usecases/add_transaction.dart';
import 'package:spender/features/add_transactions/domain/usecases/delete_transaction.dart';
import 'package:spender/features/add_transactions/domain/usecases/get_transaction.dart';
import 'package:spender/features/add_transactions/domain/usecases/update_transaction.dart';
import 'package:spender/helpers/network_call_helper/network_call_helper.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/exceptions/message_exception.dart';
////********** END IMPORTS **********////

@LazySingleton(as: AddTransactionsRemoteDataSource)
class AddTransactionsRemoteDataSourceImp
    implements AddTransactionsRemoteDataSource {
  final Logger _logger;
  final NetworkCallHelper _networkCallHelper;

  AddTransactionsRemoteDataSourceImp({
    required Logger logger,
    required NetworkCallHelper networkCallHelper,
  })  : _logger = logger,
        _networkCallHelper = networkCallHelper;
  FirebaseFirestore firestore = FirebaseFirestore.instance;

////********** START METHODS **********////
  @override
  Future<AddTransactionUsecaseOutput> addTransaction(
      AddTransactionUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "transactions",
        docIds: [],
        data: input.transaction.toJson(),
      );

      _logger.i("Added transaction response id: $response");
      return AddTransactionUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [GetTransactionUsecaseInput] is received to [getTransaction] method as parameter
  /// [GetTransactionUsecaseOutput] is returned from [getTransaction] method
  @override
  Future<GetTransactionUsecaseOutput> getTransaction(
      GetTransactionUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.queryDocuments(
        collectionPath: firestore.collection("transactions"),
        filters: input.filters,
        searchQuery: input.query?.toLowerCase(),
        orderBy: "category",
      );

      final docs = response.docs.map((e) => e.data()).toList();
      final accounts =
          docs.map((branch) => TransactionModel.fromJson(branch)).toList();
      _logger.i("Get transactions response: $accounts");
      return GetTransactionUsecaseOutput(transactions: accounts);
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [DeleteTransactionUsecaseInput] is received to [deleteTransaction] method as parameter
  /// [DeleteTransactionUsecaseOutput] is returned from [deleteTransaction] method
  @override
  Future<DeleteTransactionUsecaseOutput> deleteTransaction(
      DeleteTransactionUsecaseInput input) async {
    try {
      await _networkCallHelper.deleteDocument(
        collectionPath: "transactions",
        docIds: [input.transactionId],
      );
      return DeleteTransactionUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [UpdateTransactionUsecaseInput] is received to [updateTransaction] method as parameter
  /// [UpdateTransactionUsecaseOutput] is returned from [updateTransaction] method
  @override
  Future<UpdateTransactionUsecaseOutput> updateTransaction(
      UpdateTransactionUsecaseInput input) async {
    try {
      await _networkCallHelper.setDocument(
        collectionPath: "transactions",
        docIds: [input.transactionModel.id!],
        data: input.transactionModel.toJson(),
        merge: true,
      );
      return UpdateTransactionUsecaseOutput();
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
