import 'package:spender/features/add_account/domain/usecases/delete_account.dart';
import 'package:spender/features/auth/domain/usecases/apple_signin.dart';
import 'package:spender/features/auth/domain/usecases/check_deleted_account.dart';
import 'package:spender/features/auth/domain/usecases/google_signin.dart';
import 'package:spender/features/auth/domain/usecases/reset_password.dart';
import 'package:spender/features/auth/domain/usecases/signin.dart';
import 'package:spender/features/auth/domain/usecases/signup.dart';
import 'package:spender/features/profile/domain/usecases/delete_user_account.dart';
import 'package:spender/infrastructure/repository.dart';

////********** END IMPORTS **********////

abstract class AuthRepository extends Repository {
  /// [SigninUsecaseInput] is received to [signin] method as parameter
  /// [SigninUsecaseOutput] is returned from [signin] method
  Future<SigninUsecaseOutput> signin(SigninUsecaseInput input);

  /// [SignupUsecaseInput] is received to [signup] method as parameter
  /// [SignupUsecaseOutput] is returned from [signup] method
  Future<SignupUsecaseOutput> signup(SignupUsecaseInput input);

  /// [GoogleSigninUsecaseInput] is received to [googleSignin] method as parameter
  /// [GoogleSigninUsecaseOutput] is returned from [googleSignin] method
  Future<GoogleSigninUsecaseOutput> googleSignin(
      GoogleSigninUsecaseInput input);

  /// [AppleSigninUsecaseInput] is received to [appleSignin] method as parameter
  /// [AppleSigninUsecaseOutput] is returned from [appleSignin] method
  Future<AppleSigninUsecaseOutput> appleSignin(AppleSigninUsecaseInput input);

  /// [ResetPasswordUsecaseInput] is received to [resetPassword] method as parameter
  /// [ResetPasswordUsecaseOutput] is returned from [resetPassword] method
  Future<ResetPasswordUsecaseOutput> resetPassword(
      ResetPasswordUsecaseInput input);
  Future<CheckDeletedAccountOutput> checkDeletedAccount(
      CheckDeletedAccountInput input);
/// [DeleteAccountUsecaseInput] is received to [deleteUserAccount] method as parameter
  /// [DeleteAccountUsecaseOutput] is returned from [deleteUserAccount] method

}
