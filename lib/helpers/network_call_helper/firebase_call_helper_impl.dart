import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/helpers/network_call_helper/network_call_helper.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/exceptions/message_exception.dart';

@LazySingleton(as: NetworkCallHelper)
class FirebaseHelperImpl implements NetworkCallHelper {
  final Logger logger;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  FirebaseHelperImpl({required this.logger});

  // =========================
  // 🔹 Error Mapping Helper Methods
  // =========================

  ExceptionMessagesEnum _mapFirestoreError(String code) {
    switch (code) {
      case 'permission-denied':
        return ExceptionMessagesEnum.permissionDenied;
      case 'unavailable':
        return ExceptionMessagesEnum.unavailable;
      case 'not-found':
        return ExceptionMessagesEnum.notFound;
      case 'already-exists':
        return ExceptionMessagesEnum.alreadyExists;
      case 'resource-exhausted':
        return ExceptionMessagesEnum.resourceExhausted;
      case 'failed-precondition':
        return ExceptionMessagesEnum.failedPrecondition;
      case 'aborted':
        return ExceptionMessagesEnum.aborted;
      case 'out-of-range':
        return ExceptionMessagesEnum.outOfRange;
      case 'unimplemented':
        return ExceptionMessagesEnum.unimplemented;
      case 'internal':
        return ExceptionMessagesEnum.internal;
      case 'data-loss':
        return ExceptionMessagesEnum.dataLoss;
      case 'unauthenticated':
        return ExceptionMessagesEnum.unauthenticated;
      case 'deadline-exceeded':
        return ExceptionMessagesEnum.deadlineExceeded;
      case 'cancelled':
        return ExceptionMessagesEnum.cancelled;
      default:
        return ExceptionMessagesEnum.somethingWentWrong;
    }
  }

  ExceptionMessagesEnum _mapStorageError(String code) {
    switch (code) {
      case 'object-not-found':
        return ExceptionMessagesEnum.objectNotFound;
      case 'bucket-not-found':
        return ExceptionMessagesEnum.bucketNotFound;
      case 'project-not-found':
        return ExceptionMessagesEnum.projectNotFound;
      case 'quota-exceeded':
        return ExceptionMessagesEnum.quotaExceededStorage;
      case 'unauthenticated':
        return ExceptionMessagesEnum.unauthenticatedStorage;
      case 'unauthorized':
        return ExceptionMessagesEnum.unauthorizedStorage;
      case 'retry-limit-exceeded':
        return ExceptionMessagesEnum.retryLimitExceeded;
      case 'invalid-checksum':
        return ExceptionMessagesEnum.invalidChecksum;
      case 'canceled':
        return ExceptionMessagesEnum.canceled;
      default:
        return ExceptionMessagesEnum.somethingWentWrong;
    }
  }

  ExceptionMessagesEnum _mapAuthError(String code) {
    switch (code) {
      case 'invalid-email':
        return ExceptionMessagesEnum.invalidEmail;
      case 'weak-password':
        return ExceptionMessagesEnum.weakPassword;
      case 'email-already-in-use':
        return ExceptionMessagesEnum.emailAlreadyInUse;
      case 'wrong-password':
        return ExceptionMessagesEnum.wrongPassword;
      case 'user-not-found':
        return ExceptionMessagesEnum.userNotFound;
      case 'user-disabled':
        return ExceptionMessagesEnum.userDisabled;
      case 'too-many-requests':
        return ExceptionMessagesEnum.tooManyRequests;
      case 'network-request-failed':
        return ExceptionMessagesEnum.networkRequestFailed;
      case 'operation-not-allowed':
        return ExceptionMessagesEnum.operationNotAllowed;
      case 'session-expired':
        return ExceptionMessagesEnum.sessionExpired;
      case 'provider-already-linked':
        return ExceptionMessagesEnum.providerAlreadyLinked;
      case 'credential-already-in-use':
        return ExceptionMessagesEnum.credentialAlreadyInUse;
      case 'requires-recent-login':
        return ExceptionMessagesEnum.requiresRecentLogin;
      case 'invalid-phone-number':
        return ExceptionMessagesEnum.invalidPhoneNumber;
      case 'quota-exceeded':
        return ExceptionMessagesEnum.quotaExceeded;
      case 'missing-phone-number':
        return ExceptionMessagesEnum.missingPhoneNumber;
      case 'invalid-verification-id':
        return ExceptionMessagesEnum.invalidVerificationId;
      case 'account-exists-with-different-credential':
        return ExceptionMessagesEnum.accountExistsWithDifferentCredential;
      case 'invalid-credential':
        return ExceptionMessagesEnum.invalidCredential;
      case 'invalid-verification-code':
        return ExceptionMessagesEnum.invalidCode;
      case 'missing-verification-code':
        return ExceptionMessagesEnum.missingCode;
      case 'missing-verification-id':
        return ExceptionMessagesEnum.missingVerificationId;
      case 'captcha-check-failed':
        return ExceptionMessagesEnum.captchaCheckFailed;
      case 'invalid-app-credential':
        return ExceptionMessagesEnum.invalidAppCredential;
      case 'internal-error':
        return ExceptionMessagesEnum.errorSendingOtp;
      case 'missing-app-credential':
        return ExceptionMessagesEnum.missingAppCredential;
      default:
        return ExceptionMessagesEnum.somethingWentWrong;
    }
  }

  ExceptionMessagesEnum _mapGoogleAuthError(String code) {
    switch (code) {
      case 'invalid-account':
        return ExceptionMessagesEnum.invalidCredential;

      // Common auth errors that also apply to Google Sign-In
      case 'account-exists-with-different-credential':
        return ExceptionMessagesEnum.accountExistsWithDifferentCredential;

      case 'invalid-credential':
        return ExceptionMessagesEnum.invalidCredential;

      case 'user-cancelled':
      case 'canceled':
        return ExceptionMessagesEnum.userCancelled;

      case 'operation-not-allowed':
        return ExceptionMessagesEnum.operationNotAllowed;

      case 'too-many-requests':
        return ExceptionMessagesEnum.tooManyRequests;

      case 'network-request-failed':
        return ExceptionMessagesEnum.networkRequestFailed;

      case 'user-disabled':
        return ExceptionMessagesEnum.userDisabled;

      case 'user-not-found':
        return ExceptionMessagesEnum.userNotFound;

      case 'web_context_canceled':
      case 'popup_closed_by_user':
        return ExceptionMessagesEnum.userCancelled;

      default:
        return ExceptionMessagesEnum.signInFailed;
    }
  }
  // =========================
  // 🔹 Firestore
  // =========================

  @override
  Future<String> setDocument({
    required String collectionPath,
    required List<String> docIds,
    required Map<String, dynamic> data,
    bool merge = false,
  }) async {
    try {
      final docRef = docIds.isEmpty
          ? _firestore.collection(collectionPath).doc()
          : _firestore.collection(collectionPath).doc(docIds.first);

      await docRef.set({if (docIds.isEmpty) 'id': docRef.id, ...data},
          SetOptions(merge: merge));
      logger.i('Document set at $collectionPath/${docRef.id}');
      return docRef.id;
    } on FirebaseException catch (e) {
      logger.e('Error setting document: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapFirestoreError(e.code));
    } catch (e) {
      logger.e('Error setting document: $e');
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.errorSettingDocument);
    }
  }

  @override
  Future<Map<String, dynamic>?> getDocument({
    required String collectionPath,
    required List<String> docIds,
  }) async {
    try {
      final doc =
          await _firestore.collection(collectionPath).doc(docIds.first).get();
      if (doc.exists) {
        logger.i('Document fetched: ${doc.data()}');
        return doc.data();
      } else {
        logger.w('Document not found at $collectionPath/${docIds.first}');
        return null;
      }
    } on FirebaseException catch (e) {
      logger.e('Error getting document: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapFirestoreError(e.code));
    } catch (e) {
      logger.e('Error getting document: $e');
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.errorGettingDocument);
    }
  }

  @override
  Future<void> deleteDocument({
    required String collectionPath,
    required List<String> docIds,
  }) async {
    try {
      await _firestore.collection(collectionPath).doc(docIds.first).delete();
      logger.i('Document deleted at $collectionPath/${docIds.first}');
    } on FirebaseException catch (e) {
      logger.e('Error deleting document: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapFirestoreError(e.code));
    } catch (e) {
      logger.e('Error deleting document: $e');
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.errorDeletingDocument);
    }
  }

  @override
  Future<QuerySnapshot<Map<String, dynamic>>> queryDocuments({
    required Query collectionPath,
    List<QueryFilterModel>? filters,
    String? orderBy,
    String? searchQuery,
    bool descending = false,
    int? limit,
    DocumentSnapshot? startAfter,
  }) async {
    try {
      Query query = collectionPath;

      if (filters != null && filters.isNotEmpty) {
        for (var filter in filters) {
          switch (filter.operator) {
            case 'isEqualTo':
              query = query.where(filter.field, isEqualTo: filter.value);
              break;
            case 'isNotEqualTo':
              query = query.where(filter.field, isNotEqualTo: filter.value);
              break;
            case 'isLessThan':
              query = query.where(filter.field, isLessThan: filter.value);
              break;
            case 'isLessThanOrEqualTo':
              query =
                  query.where(filter.field, isLessThanOrEqualTo: filter.value);
              break;
            case 'isGreaterThan':
              query = query.where(filter.field, isGreaterThan: filter.value);
              break;
            case 'isGreaterThanOrEqualTo':
              query = query.where(filter.field,
                  isGreaterThanOrEqualTo: filter.value);
              break;
            case 'arrayContains':
              query = query.where(filter.field, arrayContains: filter.value);
              break;
            case 'arrayContainsAny':
              query = query.where(filter.field, arrayContainsAny: filter.value);
              break;
            case 'whereIn':
              query = query.where(filter.field, whereIn: filter.value);
              break;
            case 'whereNotIn':
              query = query.where(filter.field, whereNotIn: filter.value);
              break;
            default:
              throw ArgumentError('Unsupported operator: ${filter.operator}');
          }
        }
      }

      if (orderBy != null) {
        query = query.orderBy(orderBy, descending: descending);
      }

      if (startAfter != null) {
        query = query.startAfterDocument(startAfter);
      }

      if (limit != null) {
        query = query.limit(limit);
      }

      if (searchQuery != null) {
        query = query.startAt([searchQuery]).endAt(['$searchQuery\uf8ff']);
      }

      final snapshot = await query.get();
      return snapshot as QuerySnapshot<Map<String, dynamic>>;
    } on FirebaseException catch (e) {
      logger.e('Error querying documents: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapFirestoreError(e.code));
    } catch (e) {
      logger.e('Error querying documents: $e');
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.errorQueryingDocuments);
    }
  }

  // =========================
  // 🔹 Firebase Storage
  // =========================

  @override
  Future<String> uploadFile({
    required String storagePath,
    required String localFilePath,
  }) async {
    try {
      final ref = _storage.ref().child(storagePath);
      final uploadTask = await ref.putFile(File(localFilePath));
      final downloadUrl = await uploadTask.ref.getDownloadURL();
      logger.i('File uploaded. URL: $downloadUrl');
      return downloadUrl;
    } on FirebaseException catch (e) {
      logger.e('Error uploading file: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapStorageError(e.code));
    } catch (e) {
      logger.e('Error uploading file: $e');
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.errorUploadingFile);
    }
  }

  @override
  Future<void> deleteFile({required String fileUrl}) async {
    try {
      final ref = _storage.refFromURL(fileUrl);
      await ref.delete();
      logger.i('File deleted: $fileUrl');
    } on FirebaseException catch (e) {
      logger.e('Error deleting file: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapStorageError(e.code));
    } catch (e) {
      logger.e('Error deleting file: $e');
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.errorDeletingFile);
    }
  }

  // =========================
  // 🔹 Firebase Auth
  // =========================

  @override
  Future<Map<String, dynamic>> signUpWithEmail({
    required String email,
    required String password,
    required Map<String, dynamic> userData,
    required String collectionPath,
  }) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;
      final finalUserData = {
        ...userData,
        'id': uid,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
      };

      await _firestore.collection(collectionPath).doc(uid).set(finalUserData);

      logger.i('User signed up and data stored for UID: $uid');
      return finalUserData;
    } on FirebaseAuthException catch (e) {
      logger.e('Sign-up error: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapAuthError(e.code));
    } on FirebaseException catch (e) {
      logger.e('Firestore error during signup: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapFirestoreError(e.code));
    } catch (e) {
      logger.e('Sign-up error: $e');
      throw MessageException(messageEnum: ExceptionMessagesEnum.errorSignup);
    }
  }

  @override
  Future<Map<String, dynamic>> loginWithEmail({
    required String email,
    required String password,
    required String collectionPath,
  }) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;
      final doc = await _firestore.collection(collectionPath).doc(uid).get();

      if (!doc.exists) {
        await signOut();
        throw MessageException(messageEnum: ExceptionMessagesEnum.userNotFound);
      }

      logger.i('User logged in and data fetched for UID: $uid');
      return doc.data()!;
    } on FirebaseAuthException catch (e) {
      logger.e('Login error: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapAuthError(e.code));
    } on FirebaseException catch (e) {
      logger.e('Firestore error during login: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapFirestoreError(e.code));
    } catch (e) {
      if (e is MessageException) rethrow;
      logger.e('Login error: $e');
      throw MessageException(messageEnum: ExceptionMessagesEnum.errorLogin);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      logger.i('User signed out');
    } on FirebaseAuthException catch (e) {
      logger.e('Sign-out error: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapAuthError(e.code));
    } catch (e) {
      logger.e('Sign-out error: $e');
      throw MessageException(messageEnum: ExceptionMessagesEnum.errorSignout);
    }
  }

  @override
  Future<Map<String, dynamic>?> getCurrentUser({
    required String collectionPath,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        logger.w('No authenticated user found');
        return null;
      }

      final doc =
          await _firestore.collection(collectionPath).doc(user.uid).get();
      return doc.exists ? doc.data() : null;
    } on FirebaseException catch (e) {
      logger.e('Error fetching current user: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapFirestoreError(e.code));
    } catch (e) {
      logger.e('Error fetching current user: $e');
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.errorGettingDocument);
    }
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      logger.i('Password reset email sent to $email');
    } on FirebaseAuthException catch (e) {
      logger.e('Error sending reset email: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapAuthError(e.code));
    } catch (e) {
      logger.e('Error sending reset email: $e');
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.errorSendingResetEmail);
    }
  }

  @override
  Future<void> updatePassword({
    required String newPassword,
    required String password,
  }) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw MessageException(messageEnum: ExceptionMessagesEnum.userNotFound);
      }

      final cred =
          EmailAuthProvider.credential(email: user.email!, password: password);
      await user.reauthenticateWithCredential(cred);
      await user.updatePassword(newPassword);
      logger.i('Password updated successfully');
    } on FirebaseAuthException catch (e) {
      logger.e('Error updating password: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapAuthError(e.code));
    } catch (e) {
      if (e is MessageException) rethrow;
      logger.e('Error updating password: $e');
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.errorUpdatingPassword);
    }
  }

  @override
  Future<void> deleteUser() async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        throw MessageException(messageEnum: ExceptionMessagesEnum.userNotFound);
      }
      await user.delete();
      logger.i('User deleted successfully');
    } on FirebaseAuthException catch (e) {
      logger.e('Error deleting user: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapAuthError(e.code));
    } catch (e) {
      if (e is MessageException) rethrow;
      logger.e('Error deleting user: $e');
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.errorDeletingUser);
    }
  }

  @override
  Future<void> softDeleteUser({
    required String password,
    required String reason,
  }) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw MessageException(messageEnum: ExceptionMessagesEnum.userNotFound);
      }

      final cred =
          EmailAuthProvider.credential(email: user.email!, password: password);
      await user.reauthenticateWithCredential(cred);

      await _firestore.collection('users').doc(user.uid).update({
        'isDeleted': true,
        "deletedDateandTime": Timestamp.now(),
        "reasonForAccountDeletion": reason
      });
      logger.i('User soft deleted successfully');
    } on FirebaseAuthException catch (e) {
      logger.e('Error soft deleting user: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapAuthError(e.code));
    } on FirebaseException catch (e) {
      logger.e('Firestore error during soft delete: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapFirestoreError(e.code));
    } catch (e) {
      if (e is MessageException) rethrow;
      logger.e('Error soft deleting user: $e');
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.errorDeletingUser);
    }
  }

  @override
  Future<bool> checkInternet() async {
    try {
      var resp = await http
          .get(Uri.parse("https://www.google.com"))
          .timeout(const Duration(seconds: 10));
      if (resp.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } on TimeoutException catch (e) {
      logger.e('Timeout: $e');
      return false;
    } on SocketException catch (e) {
      logger.e('No internet connection: $e');
      return false;
    } catch (e) {
      logger.e('Internet check error: $e');
      return false;
    }
  }

  @override
  Stream<List<Map<String, dynamic>>> queryDocumentsStream({
    required Query collectionPath,
    List<QueryFilterModel>? filters,
    String? orderBy,
    bool descending = false,
    int? limit,
    dynamic startAfter,
  }) {
    Query query = collectionPath;

    if (filters != null && filters.isNotEmpty) {
      for (var filter in filters) {
        switch (filter.operator) {
          case 'isEqualTo':
            query = query.where(filter.field, isEqualTo: filter.value);
            break;
          case 'isNotEqualTo':
            query = query.where(filter.field, isNotEqualTo: filter.value);
            break;
          case 'isLessThan':
            query = query.where(filter.field, isLessThan: filter.value);
            break;
          case 'isLessThanOrEqualTo':
            query =
                query.where(filter.field, isLessThanOrEqualTo: filter.value);
            break;
          case 'isGreaterThan':
            query = query.where(filter.field, isGreaterThan: filter.value);
            break;
          case 'isGreaterThanOrEqualTo':
            query =
                query.where(filter.field, isGreaterThanOrEqualTo: filter.value);
            break;
          case 'arrayContains':
            query = query.where(filter.field, arrayContains: filter.value);
            break;
          case 'arrayContainsAny':
            query = query.where(filter.field, arrayContainsAny: filter.value);
            break;
          case 'whereIn':
            query = query.where(filter.field, whereIn: filter.value);
            break;
          case 'whereNotIn':
            query = query.where(filter.field, whereNotIn: filter.value);
            break;
          default:
            throw ArgumentError('Unsupported operator: ${filter.operator}');
        }
      }
    }

    if (orderBy != null) {
      query = query.orderBy(orderBy, descending: descending);
    }

    if (limit != null) {
      query = query.limit(limit);
    }

    if (startAfter != null) {
      query = query.startAfter([startAfter]);
    }

    return query.snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => doc.data() as Map<String, dynamic>)
              .toList(),
        );
  }

  // =========================
  // 🔹 Phone Authentication
  // =========================

  @override
  Future<String> sendOtp({
    required String phoneNumber,
    Duration timeout = const Duration(seconds: 60),
  }) async {
    try {
      final completer = Completer<String>();

      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        timeout: timeout,
        verificationCompleted: (PhoneAuthCredential credential) async {
          logger.i('OTP auto-retrieval completed');
        },
        verificationFailed: (FirebaseAuthException e) {
          logger.e('OTP verification failed: ${e.code} - ${e.message}');

          if (!completer.isCompleted) {
            completer.completeError(
              MessageException(messageEnum: _mapAuthError(e.code)),
            );
          }
        },
        codeSent: (String verificationId, int? resendToken) {
          logger.i('OTP code sent to $phoneNumber');
          if (!completer.isCompleted) {
            completer.complete(verificationId);
          }
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          logger.w('OTP auto-retrieval timeout for $phoneNumber');
        },
      );

      return completer.future;
    } on FirebaseAuthException catch (e) {
      logger.e('Error sending OTP (Firebase): ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapAuthError(e.code));
    } catch (e) {
      logger.e('Error sending OTP: $e');
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.errorSendingOtp);
    }
  }

  @override
  Future<PhoneAuthCredential> verifyOtp({
    required String verificationId,
    required String smsCode,
  }) async {
    try {
      // Create secondary Firebase app (to avoid changing currentUser)
      final secondaryApp = await Firebase.initializeApp(
        name: 'otpVerifierApp',
        options: Firebase.app().options,
      );

      final secondaryAuth = FirebaseAuth.instanceFor(app: secondaryApp);

      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );

      // Verify OTP using secondary auth (isolated from main session)
      final userCredential =
          await secondaryAuth.signInWithCredential(credential);

      // Clean up
      await secondaryApp.delete();

      if (userCredential.user == null) {
        throw MessageException(
          messageEnum: ExceptionMessagesEnum.errorVerifyingOtp,
        );
      }

      return credential;
    } on FirebaseAuthException catch (e) {
      logger.e('OTP verification failed: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapAuthError(e.code));
    } catch (e) {
      if (e is MessageException) rethrow;
      logger.e('OTP verification failed: $e');
      throw MessageException(
        messageEnum: ExceptionMessagesEnum.errorVerifyingOtp,
      );
    }
  }

  @override
  Future<UserCredential> linkPhoneCredentialToEmailUser({
    required PhoneAuthCredential phoneUserCredential,
  }) async {
    try {
      final emailUser = _auth.currentUser;
      if (emailUser == null) {
        logger.e('Link phone failed: No authenticated email user found');
        throw MessageException(
          messageEnum: ExceptionMessagesEnum.userNotFound,
        );
      }

      final linkedUser =
          await emailUser.linkWithCredential(phoneUserCredential);

      logger.i(
          'Phone credential linked successfully to email user UID: ${emailUser.uid}');
      return linkedUser;
    } on FirebaseAuthException catch (e) {
      logger.e('Link phone Firebase error: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapAuthError(e.code));
    } catch (e) {
      if (e is MessageException) rethrow;
      logger.e('Link phone error: $e');
      throw MessageException(
        messageEnum: ExceptionMessagesEnum.errorLinkingPhone,
      );
    }
  }

  // =========================
  // 🔹 Google Sign-In
  // =========================

  @override
  Future<Map<String, dynamic>> signInWithGoogle({
    required String collectionPath,
    required UserModel userModel,
  }) async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn.instance;

      await googleSignIn.initialize(
        serverClientId:
            '958812925749-v61oenekunqolakqjlvbo5hac67cnmru.apps.googleusercontent.com',
      );
      final GoogleSignInAccount googleUser = await googleSignIn.authenticate();

      if (googleUser.authentication.idToken == null) {
        throw MessageException(
          messageEnum: ExceptionMessagesEnum.operationNotAllowed,
        ); // user cancelled
      }

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user!;
      final uid = user.uid;

      final doc = await _firestore.collection(collectionPath).doc(uid).get();

      if (doc.exists) {
        logger.i('Google login successful, existing user UID: $uid');
        return doc.data()!;
      } else {
        userModel = userModel.copyWith(
            id: uid,
            email: user.email,
            name: user.displayName,
            imageUrl: user.photoURL,
            createdAt: Timestamp.now());

        await _firestore
            .collection(collectionPath)
            .doc(uid)
            .set({"id": uid, ...userModel.toJson()});

        logger.i('Google sign-up successful, new user UID: $uid');
        return userModel.toJson();
      }
    } on FirebaseAuthException catch (e) {
      logger.e('Google sign-in error: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapAuthError(e.code));
    } on FirebaseException catch (e) {
      logger
          .e('Firestore error during Google sign-in: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapFirestoreError(e.code));
    } on GoogleSignInException catch (e) {
      logger.e('Google sign-in error: ${e.description} - ${e.code.name}');
      throw MessageException(messageEnum: _mapGoogleAuthError(e.code.name));
    } catch (e) {
      if (e is MessageException) rethrow;
      logger.e('Google sign-in error: $e');
      throw MessageException(messageEnum: ExceptionMessagesEnum.signInFailed);
    }
  }

  // =========================
  // 🔹 Apple Sign-In
  // =========================

  @override
  Future<Map<String, dynamic>> signInWithApple({
    required String collectionPath,
    required UserModel userModel,
  }) async {
    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      if (appleCredential.identityToken == null) {
        throw MessageException(
          messageEnum: ExceptionMessagesEnum.appleSignInInvalidResponse,
        );
      }

      final oauthCredential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      final userCredential = await _auth.signInWithCredential(oauthCredential);
      final user = userCredential.user!;
      final uid = user.uid;

      final doc = await _firestore.collection(collectionPath).doc(uid).get();

      if (doc.exists) {
        logger.i('Apple login successful, existing user UID: $uid');
        return doc.data()!;
      } else {
        userModel = userModel.copyWith(
          id: uid,
          email: user.email,
          name: appleCredential.givenName,
          imageUrl: "",
          createdAt: Timestamp.now(),
        );

        await _firestore
            .collection(collectionPath)
            .doc(uid)
            .set({"id": uid, ...userModel.toJson()});

        logger.i('Apple sign-up successful, new user UID: $uid');
        return userModel.toJson();
      }
    } on SignInWithAppleAuthorizationException catch (e) {
      logger.e('Apple sign-in authorization error: ${e.code} - ${e.message}');

      if (e.code == AuthorizationErrorCode.canceled) {
        throw MessageException(
          messageEnum: ExceptionMessagesEnum.appleSignInCancelled,
        );
      } else {
        throw MessageException(
          messageEnum: ExceptionMessagesEnum.appleSignInFailed,
        );
      }
    } on FirebaseAuthException catch (e) {
      logger.e('Apple sign-in Firebase error: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapAuthError(e.code));
    } on FirebaseException catch (e) {
      logger
          .e('Firestore error during Apple sign-in: ${e.code} - ${e.message}');
      throw MessageException(messageEnum: _mapFirestoreError(e.code));
    } catch (e) {
      if (e is MessageException) rethrow;
      logger.e('Apple sign-in error: $e');
      throw MessageException(
        messageEnum: ExceptionMessagesEnum.appleSignInFailed,
      );
    }
  }

  @override
  Future<void> sendEmailVerification() async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        logger.e('No user currently signed in for email verification');
        throw MessageException(
          messageEnum: ExceptionMessagesEnum.userNotFound,
        );
      }

      await user.sendEmailVerification();
      logger.i('Email verification sent to ${user.email}');
    } on FirebaseAuthException catch (e) {
      logger.e('Error sending email verification: ${e.code} - ${e.message}');
      throw MessageException(
        messageEnum: _mapAuthError(e.code),
      );
    } catch (e) {
      logger.e('Error sending email verification: $e');
      throw MessageException(
        messageEnum: ExceptionMessagesEnum.somethingWentWrong,
      );
    }
  }
}
