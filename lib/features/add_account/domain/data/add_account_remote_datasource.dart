import 'package:spender/features/add_account/domain/usecases/add_account.dart';
import 'package:spender/features/add_account/domain/usecases/delete_account.dart';
import 'package:spender/features/add_account/domain/usecases/get_accounts.dart';
import 'package:spender/features/add_account/domain/usecases/update_account.dart';
import 'package:spender/infrastructure/datasource.dart';

////********** END IMPORTS **********////

abstract class AddAccountRemoteDataSource extends DataSource {
  ////********** START METHODS **********////
  /// [AddAccountUsecaseInput] is received to [addAccount] method as parameter
  /// [AddAccountUsecaseOutput] is returned from [addAccount] method
  Future<AddAccountUsecaseOutput> addAccount(AddAccountUsecaseInput input);

  /// [GetAccountsUsecaseInput] is received to [getAccounts] method as parameter
  /// [GetAccountsUsecaseOutput] is returned from [getAccounts] method
  Future<GetAccountsUsecaseOutput> getAccounts(GetAccountsUsecaseInput input);

  /// [UpdateAccountUsecaseInput] is received to [updateAccount] method as parameter
  /// [UpdateAccountUsecaseOutput] is returned from [updateAccount] method
  Future<UpdateAccountUsecaseOutput> updateAccount(
      UpdateAccountUsecaseInput input);

  /// [DeleteAccountUsecaseInput] is received to [deleteAccount] method as parameter
  /// [DeleteAccountUsecaseOutput] is returned from [deleteAccount] method
  Future<DeleteAccountUsecaseOutput> deleteAccount(
      DeleteAccountUsecaseInput input);

////********** END METHODS **********////
}
