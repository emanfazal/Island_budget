import 'package:injectable/injectable.dart';
import 'package:spender/features/add_transactions/domain/data/add_transactions_remote_datasource.dart';
import 'package:spender/features/add_transactions/domain/repository/add_transactions_repository.dart';
import 'package:spender/features/add_transactions/domain/usecases/add_transaction.dart';
import 'package:spender/features/add_transactions/domain/usecases/delete_transaction.dart';
import 'package:spender/features/add_transactions/domain/usecases/get_transaction.dart';
import 'package:spender/features/add_transactions/domain/usecases/update_transaction.dart';

////********** END IMPORTS **********////

@LazySingleton(as: AddTransactionsRepository)
class AddTransactionsRepositoryImp implements AddTransactionsRepository {
////********** START VARIABLES **********////
  final AddTransactionsRemoteDataSource _addTransactionsRemoteDataSource;
////********** END VARIABLES **********////

  AddTransactionsRepositoryImp({
////********** START RECEIVE VALUES **********////
    required AddTransactionsRemoteDataSource addTransactionsRemoteDataSource,
////********** END RECEIVE VALUES **********////
  }) :
////********** START SET VALUES **********////
        _addTransactionsRemoteDataSource = addTransactionsRemoteDataSource
////********** END SET VALUES **********////
  ;

////********** START METHODS **********////
  /// [AddTransactionUsecaseInput] is received to [addTransaction] method as parameter
  /// [AddTransactionUsecaseOutput] is returned from [addTransaction] method
  @override
  Future<AddTransactionUsecaseOutput> addTransaction(
      AddTransactionUsecaseInput input) async {
    return _addTransactionsRemoteDataSource.addTransaction(input);
  }

  /// [GetTransactionUsecaseInput] is received to [getTransaction] method as parameter
  /// [GetTransactionUsecaseOutput] is returned from [getTransaction] method
  @override
  Future<GetTransactionUsecaseOutput> getTransaction(
      GetTransactionUsecaseInput input) async {
    return _addTransactionsRemoteDataSource.getTransaction(input);
  }

  /// [DeleteTransactionUsecaseInput] is received to [deleteTransaction] method as parameter
  /// [DeleteTransactionUsecaseOutput] is returned from [deleteTransaction] method
  @override
  Future<DeleteTransactionUsecaseOutput> deleteTransaction(
      DeleteTransactionUsecaseInput input) async {
    return _addTransactionsRemoteDataSource.deleteTransaction(input);
  }

  /// [UpdateTransactionUsecaseInput] is received to [updateTransaction] method as parameter
  /// [UpdateTransactionUsecaseOutput] is returned from [updateTransaction] method
  @override
  Future<UpdateTransactionUsecaseOutput> updateTransaction(
      UpdateTransactionUsecaseInput input) async {
    return _addTransactionsRemoteDataSource.updateTransaction(input);
  }

////********** END METHODS **********////
}
