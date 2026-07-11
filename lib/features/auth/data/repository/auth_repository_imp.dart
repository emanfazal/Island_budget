import 'package:injectable/injectable.dart';
import 'package:spender/features/add_account/domain/usecases/delete_account.dart';
import 'package:spender/features/auth/domain/data/auth_remote_datasource.dart';
import 'package:spender/features/auth/domain/repository/auth_repository.dart';
import 'package:spender/features/auth/domain/usecases/apple_signin.dart';
import 'package:spender/features/auth/domain/usecases/check_deleted_account.dart';
import 'package:spender/features/auth/domain/usecases/google_signin.dart';
import 'package:spender/features/auth/domain/usecases/reset_password.dart';
import 'package:spender/features/auth/domain/usecases/signin.dart';
import 'package:spender/features/auth/domain/usecases/signup.dart';
import 'package:spender/features/profile/domain/usecases/delete_user_account.dart';

////********** END IMPORTS **********////

@LazySingleton(as: AuthRepository)
class AuthRepositoryImp implements AuthRepository {
////********** START VARIABLES **********////
  final AuthRemoteDataSource _authRemoteDataSource;
////********** END VARIABLES **********////

  AuthRepositoryImp({
////********** START RECEIVE VALUES **********////
    required AuthRemoteDataSource authRemoteDataSource,
////********** END RECEIVE VALUES **********////
  }) :
////********** START SET VALUES **********////
        _authRemoteDataSource = authRemoteDataSource
////********** END SET VALUES **********////
  ;

////********** START METHODS **********////
  /// [SigninUsecaseInput] is received to [signin] method as parameter
  /// [SigninUsecaseOutput] is returned from [signin] method
  @override
  Future<SigninUsecaseOutput> signin(SigninUsecaseInput input) async {
    return _authRemoteDataSource.signin(input);
  }

  /// [SignupUsecaseInput] is received to [signup] method as parameter
  /// [SignupUsecaseOutput] is returned from [signup] method
  @override
  Future<SignupUsecaseOutput> signup(SignupUsecaseInput input) async {
    return _authRemoteDataSource.signup(input);
  }

  /// [GoogleSigninUsecaseInput] is received to [googleSignin] method as parameter
  /// [GoogleSigninUsecaseOutput] is returned from [googleSignin] method
  @override
  Future<GoogleSigninUsecaseOutput> googleSignin(
      GoogleSigninUsecaseInput input) async {
    return _authRemoteDataSource.googleSignin(input);
  }

  /// [AppleSigninUsecaseInput] is received to [appleSignin] method as parameter
  /// [AppleSigninUsecaseOutput] is returned from [appleSignin] method
  @override
  Future<AppleSigninUsecaseOutput> appleSignin(
      AppleSigninUsecaseInput input) async {
    return _authRemoteDataSource.appleSignin(input);
  }

  /// [ResetPasswordUsecaseInput] is received to [resetPassword] method as parameter
  /// [ResetPasswordUsecaseOutput] is returned from [resetPassword] method
  @override
  Future<ResetPasswordUsecaseOutput> resetPassword(ResetPasswordUsecaseInput input) async {
    return _authRemoteDataSource.resetPassword(input);
  }
  @override
  Future<CheckDeletedAccountOutput> checkDeletedAccount(
      CheckDeletedAccountInput input) async {
    return _authRemoteDataSource.checkDeletedAccount(input);
  }


}

