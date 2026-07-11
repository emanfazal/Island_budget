import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart'; // <-- For PhoneAuthCredential

abstract class NetworkCallHelper {

  /// Create or overwrite a document.
  Future<String> setDocument({
    required String collectionPath,
    required List<String> docIds,
    required Map<String, dynamic> data,
    bool merge = false, // if true, behaves like update
  });

  /// Get a document by path.
  Future<Map<String, dynamic>?> getDocument({
    required String collectionPath,
    required List<String> docIds,
  });

  /// Delete a document.
  Future<void> deleteDocument({
    required String collectionPath,
    required List<String> docIds,
  });

  /// Generic query function.
  Future<QuerySnapshot<Map<String, dynamic>>> queryDocuments({
    required Query collectionPath,
    List<QueryFilterModel>? filters,
    String? orderBy,
    bool descending = false,
    int? limit,
    DocumentSnapshot? startAfter,
    String? searchQuery,
  });

  // =========================
  // 🔹 Firebase Storage
  // =========================

  /// Upload file and return URL.
  Future<String> uploadFile({
    required String storagePath,
    required String localFilePath,
  });

  /// Delete file.
  Future<void> deleteFile({required String fileUrl});

  // =========================
  // 🔹 Firebase Auth (Email)
  // =========================

  Future<Map<String, dynamic>> signUpWithEmail({
    required String email,
    required String password,
    required Map<String, dynamic> userData,
    required String collectionPath,
  });

  Future<Map<String, dynamic>> loginWithEmail({
    required String email,
    required String password,
    required String collectionPath,
  });

  Future<void> signOut();

  Future<Map<String, dynamic>?> getCurrentUser({
    required String collectionPath,
  });

  Future<void> sendPasswordResetEmail({required String email});

  Future<void> updatePassword({
    required String newPassword,
    required String password,
  });

  Future<void> deleteUser();

  Future<void> softDeleteUser({
    required String password,
    required String reason,
  });

  /// check internet
  Future<bool> checkInternet();

  /// stream
  Stream<List<Map<String, dynamic>>> queryDocumentsStream({
    required Query collectionPath,
    List<QueryFilterModel>? filters,
    String? orderBy,
    bool descending = false,
    int? limit,
    dynamic startAfter,
  });

  // =========================
  // 🔹 Firebase Auth (Phone / OTP)
  // =========================

  /// Send OTP to a phone number.
  ///
  /// Returns a [verificationId] which you will use in [verifyOtp].
  Future<String> sendOtp({
    required String phoneNumber,
    Duration timeout = const Duration(seconds: 60),
  });

  /// Verify OTP using the [verificationId] from [sendOtp].
  ///
  /// If successful, returns a [UserCredential] for the authenticated user.
  Future<PhoneAuthCredential> verifyOtp({
    required String verificationId,
    required String smsCode,
  });

  Future<UserCredential> linkPhoneCredentialToEmailUser({
    required PhoneAuthCredential phoneUserCredential,
  });

  /// Sign in with Google using Firebase Authentication.
  Future<Map<String, dynamic>> signInWithGoogle({
    required String collectionPath,
    required UserModel userModel,
  });

  /// Sign in with Apple using Firebase Authentication.
  Future<Map<String, dynamic>> signInWithApple({
    required String collectionPath,
    required UserModel userModel,
  });

  // =========================
  // 🔹 Firebase Auth (Email Verification)
  // =========================

  /// Send email verification to the currently signed-in user.
  Future<void> sendEmailVerification();
}
