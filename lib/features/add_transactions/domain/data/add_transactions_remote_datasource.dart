import 'package:spender/features/add_transactions/domain/usecases/add_transaction.dart';
import 'package:spender/features/add_transactions/domain/usecases/delete_transaction.dart';
import 'package:spender/features/add_transactions/domain/usecases/get_transaction.dart';
import 'package:spender/features/add_transactions/domain/usecases/update_transaction.dart';
import 'package:spender/infrastructure/datasource.dart';

////********** END IMPORTS **********////

abstract class AddTransactionsRemoteDataSource extends DataSource {
  ////********** START METHODS **********////
  /// [AddTransactionUsecaseInput] is received to [addTransaction] method as parameter
  /// [AddTransactionUsecaseOutput] is returned from [addTransaction] method
  Future<AddTransactionUsecaseOutput> addTransaction(
      AddTransactionUsecaseInput input);

  /// [GetTransactionUsecaseInput] is received to [getTransaction] method as parameter
  /// [GetTransactionUsecaseOutput] is returned from [getTransaction] method
  Future<GetTransactionUsecaseOutput> getTransaction(
      GetTransactionUsecaseInput input);

  /// [DeleteTransactionUsecaseInput] is received to [deleteTransaction] method as parameter
  /// [DeleteTransactionUsecaseOutput] is returned from [deleteTransaction] method
  Future<DeleteTransactionUsecaseOutput> deleteTransaction(
      DeleteTransactionUsecaseInput input);

  /// [UpdateTransactionUsecaseInput] is received to [updateTransaction] method as parameter
  /// [UpdateTransactionUsecaseOutput] is returned from [updateTransaction] method
  Future<UpdateTransactionUsecaseOutput> updateTransaction(
      UpdateTransactionUsecaseInput input);

////********** END METHODS **********////
}
