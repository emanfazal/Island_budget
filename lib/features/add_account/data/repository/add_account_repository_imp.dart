import 'package:injectable/injectable.dart';
import 'package:spender/features/add_account/domain/data/add_account_remote_datasource.dart';
import 'package:spender/features/add_account/domain/repository/add_account_repository.dart';
import 'package:spender/features/add_account/domain/usecases/add_account.dart';
import 'package:spender/features/add_account/domain/usecases/delete_account.dart';
import 'package:spender/features/add_account/domain/usecases/get_accounts.dart';
import 'package:spender/features/add_account/domain/usecases/update_account.dart';

////********** END IMPORTS **********////

@LazySingleton(as: AddAccountRepository)
class AddAccountRepositoryImp implements AddAccountRepository {
////********** START VARIABLES **********////
  final AddAccountRemoteDataSource _addAccountRemoteDataSource;
////********** END VARIABLES **********////

  AddAccountRepositoryImp({
////********** START RECEIVE VALUES **********////
    required AddAccountRemoteDataSource addAccountRemoteDataSource,
////********** END RECEIVE VALUES **********////
  }) :
////********** START SET VALUES **********////
        _addAccountRemoteDataSource = addAccountRemoteDataSource
////********** END SET VALUES **********////
  ;

////********** START METHODS **********////
  /// [AddAccountUsecaseInput] is received to [addAccount] method as parameter
  /// [AddAccountUsecaseOutput] is returned from [addAccount] method
  @override
  Future<AddAccountUsecaseOutput> addAccount(
      AddAccountUsecaseInput input) async {
    return _addAccountRemoteDataSource.addAccount(input);
  }

  /// [GetAccountsUsecaseInput] is received to [getAccounts] method as parameter
  /// [GetAccountsUsecaseOutput] is returned from [getAccounts] method
  @override
  Future<GetAccountsUsecaseOutput> getAccounts(
      GetAccountsUsecaseInput input) async {
    return _addAccountRemoteDataSource.getAccounts(input);
  }

  /// [UpdateAccountUsecaseInput] is received to [updateAccount] method as parameter
  /// [UpdateAccountUsecaseOutput] is returned from [updateAccount] method
  @override
  Future<UpdateAccountUsecaseOutput> updateAccount(
      UpdateAccountUsecaseInput input) async {
    return _addAccountRemoteDataSource.updateAccount(input);
  }

  /// [DeleteAccountUsecaseInput] is received to [deleteAccount] method as parameter
  /// [DeleteAccountUsecaseOutput] is returned from [deleteAccount] method
  @override
  Future<DeleteAccountUsecaseOutput> deleteAccount(
      DeleteAccountUsecaseInput input) async {
    return _addAccountRemoteDataSource.deleteAccount(input);
  }

////********** END METHODS **********////
}
