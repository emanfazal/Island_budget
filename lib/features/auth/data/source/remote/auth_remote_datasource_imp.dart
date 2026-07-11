import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:spender/features/auth/domain/data/auth_remote_datasource.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/features/auth/domain/usecases/apple_signin.dart';
import 'package:spender/features/auth/domain/usecases/check_deleted_account.dart';
import 'package:spender/features/auth/domain/usecases/google_signin.dart';
import 'package:spender/features/auth/domain/usecases/reset_password.dart';
import 'package:spender/features/auth/domain/usecases/signin.dart';
import 'package:spender/features/auth/domain/usecases/signup.dart';
import 'package:spender/features/profile/domain/usecases/delete_user_account.dart';
import 'package:spender/helpers/network_call_helper/network_call_helper.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/exceptions/message_exception.dart';

////********** END IMPORTS **********////

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImp implements AuthRemoteDataSource {
  final Logger _logger;
  final NetworkCallHelper _networkCallHelper;

  AuthRemoteDataSourceImp({
    required Logger logger,
    required NetworkCallHelper networkCallHelper,
  })  : _logger = logger,
        _networkCallHelper = networkCallHelper;



////********** START METHODS **********////
  @override
  Future<SigninUsecaseOutput> signin(SigninUsecaseInput input) async {
    try {
      // Perform the login attempt by fetching user data from Firestore
      final response = await _networkCallHelper.loginWithEmail(
        email: input.email,
        password: input.password,
        collectionPath: "users",
      );

      _logger.i("Login response: $response");

      // Create user model from response data
      final user = UserModel.fromJson(response);

      // Check if the user is marked as deleted
      if (user.isDeleted == true) {
        _logger.i("Signin response: $response");
        // If the user is deleted, return a specific result indicating the user is deleted
      }

      // If user is not deleted, return the normal output with the user
      return SigninUsecaseOutput(user: user);
    } on MessageException catch (e) {
      _logger.i("Error at signin: ${e.messageEnum}");
      rethrow;
    }
  }


  /// [SignupUsecaseInput] is received to [signup] method as parameter
  /// [SignupUsecaseOutput] is returned from [signup] method
  @override
  Future<SignupUsecaseOutput> signup(SignupUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.signUpWithEmail(
        email: input.email,
        password: input.password,
        collectionPath: "users",
        userData: input.user.toJson(),
      );
      _logger.i("Signup response: $response");
      return SignupUsecaseOutput();
    } on MessageException catch (e) {
      _logger.i("Error at signup: ${e.messageEnum}");
      rethrow;
    }
  }

  /// [GoogleSigninUsecaseInput] is received to [googleSignin] method as parameter
  /// [GoogleSigninUsecaseOutput] is returned from [googleSignin] method
  @override
  Future<GoogleSigninUsecaseOutput> googleSignin(
      GoogleSigninUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.signInWithGoogle(
        collectionPath: "users",
        userModel: input.user,
      );
      _logger.i("google sign in response: $response");
      return GoogleSigninUsecaseOutput();
    } on MessageException catch (e) {
      _logger.i("Error at google signin: ${e.messageEnum}");
      rethrow;
    }
  }

  /// [AppleSigninUsecaseInput] is received to [appleSignin] method as parameter
  /// [AppleSigninUsecaseOutput] is returned from [appleSignin] method
  @override
  Future<AppleSigninUsecaseOutput> appleSignin(
      AppleSigninUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.signInWithApple(
        collectionPath: "users",
        userModel: input.user,
      );
      _logger.i("apple sign in response: $response");
      return AppleSigninUsecaseOutput();
    } on MessageException catch (e) {
      _logger.i("Error at apple signin: ${e.messageEnum}");
      rethrow;
    }
  }

  /// [ResetPasswordUsecaseInput] is received to [resetPassword] method as parameter
  /// [ResetPasswordUsecaseOutput] is returned from [resetPassword] method
  @override
  Future<ResetPasswordUsecaseOutput> resetPassword(
      ResetPasswordUsecaseInput input) async {
    try {
      await _networkCallHelper.sendPasswordResetEmail(
        email: input.email,
      );
      return ResetPasswordUsecaseOutput();
    } on MessageException catch (e) {
      _logger.i("Error at reset password: ${e.messageEnum}");
      rethrow;
    }
  }
//   @override
//   Future<void> deleteUserAccount(DeleteUserAccountUsecase input) async {
//     try {
//       // Ensure you're fetching the correct document using the userId from input.
//       final userRef = FirebaseFirestore.instance.collection('users').doc();
//
//       // Update the user document with is_deleted = true and deleted_at as the current timestamp.
//       await userRef.update({
//         'is_deleted': true,
//         'deleted_at': Timestamp.now(),
//       });
//
//       _logger.i('Account successfully marked as deleted');
//     } catch (e) {
//       _logger.e('Error deleting account: $e');
//       rethrow;
//     }
//   }
  @override
  Future<CheckDeletedAccountOutput> checkDeletedAccount(
      CheckDeletedAccountInput input) async {
    try {
      // Use the network helper with just the collection name
      final querySnapshot = await _networkCallHelper.queryDocuments(
        collectionPath: FirebaseFirestore.instance.collection("users"),
        filters: [
          QueryFilterModel(
            field: 'email',
            operator: 'isEqualTo',
            value: input.email,
          ),
        ],
        limit: 1,
      );

      if (querySnapshot.docs.isEmpty) {
        throw MessageException(
            messageEnum: ExceptionMessagesEnum.userNotFound);
      }

      final userDoc = querySnapshot.docs.first.data();
      final user = UserModel.fromJson(userDoc);

      // ✅ Always return the user, even if soft-deleted
      return CheckDeletedAccountOutput(user: user);
    } on MessageException {
      rethrow; // known exceptions
    } catch (e) {
      _logger.e("Error in checkDeletedAccount: $e");
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.networkRequestFailed);
    }
  }







// ////********** END METHODS **********////
}
