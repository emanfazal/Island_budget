import 'package:flutter/material.dart';
import 'package:spender/l10n/app_localizations.dart';

enum ExceptionMessagesEnum {
  // General errors
  orderExists,
  errorSettingDocument,
  errorGettingDocument,
  errorDeletingDocument,
  errorQueryingDocuments,
  errorUploadingFile,
  errorDeletingFile,
  errorSignup,
  errorLogin,
  errorSendingResetEmail,
  errorUpdatingPassword,
  errorDeletingUser,
  errorSendingOtp,
  errorVerifyingOtp,
  somethingWentWrong,
  userNotFound,
  noContent,
  phoneAlreadyUsed,
  phoneAlreadyLinked,
  errorLinkingPhone,
  errorSignout,

  // Firebase Auth specific errors
  invalidEmail,
  weakPassword,
  emailAlreadyInUse,
  wrongPassword,
  userDisabled,
  tooManyRequests,
  networkRequestFailed,
  operationNotAllowed,
  invalidVerificationCode,
  sessionExpired,
  providerAlreadyLinked,
  credentialAlreadyInUse,
  requiresRecentLogin,
  invalidPhoneNumber,
  quotaExceeded,
  missingPhoneNumber,
  invalidVerificationId,

  // Firebase Firestore specific errors
  permissionDenied,
  unavailable,
  notFound,
  alreadyExists,
  resourceExhausted,
  failedPrecondition,
  aborted,
  outOfRange,
  unimplemented,
  internal,
  dataLoss,
  unauthenticated,
  deadlineExceeded,
  cancelled,

  // Firebase Storage specific errors
  objectNotFound,
  bucketNotFound,
  projectNotFound,
  quotaExceededStorage,
  unauthenticatedStorage,
  unauthorizedStorage,
  retryLimitExceeded,
  invalidChecksum,
  canceled,

  // Google Sign-In errors
  accountExistsWithDifferentCredential,
  invalidCredential,
  userCancelled,
  signInFailed,

  // Apple Sign-In errors
  appleSignInFailed,
  appleSignInCancelled,
  appleSignInInvalidResponse,

  // Phone Auth specific errors
  invalidCode,
  missingCode,
  missingVerificationId,
  captchaCheckFailed,
  invalidAppCredential,
  missingAppCredential,

  // Network errors
  timeoutError,
  noInternetConnection, accountDeleted,
  ;

  String message(BuildContext context) {
    switch (this) {
      // General errors
      case ExceptionMessagesEnum.errorSettingDocument:
        return AppLocalizations.of(context)!.errorSettingDocument;
      case ExceptionMessagesEnum.errorGettingDocument:
        return AppLocalizations.of(context)!.errorGettingDocument;
      case ExceptionMessagesEnum.errorDeletingDocument:
        return AppLocalizations.of(context)!.errorDeletingDocument;
      case ExceptionMessagesEnum.errorQueryingDocuments:
        return AppLocalizations.of(context)!.errorQueryingDocuments;
      case ExceptionMessagesEnum.errorUploadingFile:
        return AppLocalizations.of(context)!.errorUploadingFile;
      case ExceptionMessagesEnum.errorDeletingFile:
        return AppLocalizations.of(context)!.errorDeletingFile;
      case ExceptionMessagesEnum.errorSignup:
        return AppLocalizations.of(context)!.errorSignup;
      case ExceptionMessagesEnum.errorLogin:
        return AppLocalizations.of(context)!.errorLogin;
      case ExceptionMessagesEnum.errorSendingResetEmail:
        return AppLocalizations.of(context)!.errorSendingResetEmail;
      case ExceptionMessagesEnum.errorUpdatingPassword:
        return AppLocalizations.of(context)!.errorUpdatingPassword;
      case ExceptionMessagesEnum.errorDeletingUser:
        return AppLocalizations.of(context)!.errorDeletingUser;
      case ExceptionMessagesEnum.somethingWentWrong:
        return AppLocalizations.of(context)!.somethingWentWrong;
      case ExceptionMessagesEnum.orderExists:
        return AppLocalizations.of(context)!.activeOrder;
      case ExceptionMessagesEnum.userNotFound:
        return AppLocalizations.of(context)!.userNotFound;
      case ExceptionMessagesEnum.noContent:
        return AppLocalizations.of(context)!.noContent;
      case ExceptionMessagesEnum.errorSignout:
        return AppLocalizations.of(context)!.errorSignout;
      case ExceptionMessagesEnum.errorSendingOtp:
        return AppLocalizations.of(context)!.errorSendingOtp;
      case ExceptionMessagesEnum.errorVerifyingOtp:
        return AppLocalizations.of(context)!.errorVerifyingOtp;
      case ExceptionMessagesEnum.phoneAlreadyUsed:
        return AppLocalizations.of(context)!.phoneAlreadyUsed;
      case ExceptionMessagesEnum.phoneAlreadyLinked:
        return AppLocalizations.of(context)!.phoneAlreadyLinked;
      case ExceptionMessagesEnum.errorLinkingPhone:
        return AppLocalizations.of(context)!.errorLinkingPhone;

      // Firebase Auth specific
      case ExceptionMessagesEnum.invalidEmail:
        return AppLocalizations.of(context)!.invalidEmail;
      case ExceptionMessagesEnum.weakPassword:
        return AppLocalizations.of(context)!.weakPassword;
      case ExceptionMessagesEnum.emailAlreadyInUse:
        return AppLocalizations.of(context)!.emailAlreadyInUse;
      case ExceptionMessagesEnum.wrongPassword:
        return AppLocalizations.of(context)!.wrongPassword;
      case ExceptionMessagesEnum.userDisabled:
        return AppLocalizations.of(context)!.userDisabled;
      case ExceptionMessagesEnum.tooManyRequests:
        return AppLocalizations.of(context)!.tooManyRequests;
      case ExceptionMessagesEnum.networkRequestFailed:
        return AppLocalizations.of(context)!.networkRequestFailed;
      case ExceptionMessagesEnum.operationNotAllowed:
        return AppLocalizations.of(context)!.operationNotAllowed;
      case ExceptionMessagesEnum.invalidVerificationCode:
        return AppLocalizations.of(context)!.invalidVerificationCode;
      case ExceptionMessagesEnum.sessionExpired:
        return AppLocalizations.of(context)!.sessionExpired;
      case ExceptionMessagesEnum.providerAlreadyLinked:
        return AppLocalizations.of(context)!.providerAlreadyLinked;
      case ExceptionMessagesEnum.credentialAlreadyInUse:
        return AppLocalizations.of(context)!.credentialAlreadyInUse;
      case ExceptionMessagesEnum.requiresRecentLogin:
        return AppLocalizations.of(context)!.requiresRecentLogin;
      case ExceptionMessagesEnum.invalidPhoneNumber:
        return AppLocalizations.of(context)!.invalidPhoneNumber;
      case ExceptionMessagesEnum.quotaExceeded:
        return AppLocalizations.of(context)!.quotaExceeded;
      case ExceptionMessagesEnum.missingPhoneNumber:
        return AppLocalizations.of(context)!.missingPhoneNumber;
      case ExceptionMessagesEnum.invalidVerificationId:
        return AppLocalizations.of(context)!.invalidVerificationId;

      // Firestore specific
      case ExceptionMessagesEnum.permissionDenied:
        return AppLocalizations.of(context)!.permissionDenied;
      case ExceptionMessagesEnum.unavailable:
        return AppLocalizations.of(context)!.unavailable;
      case ExceptionMessagesEnum.notFound:
        return AppLocalizations.of(context)!.notFound;
      case ExceptionMessagesEnum.alreadyExists:
        return AppLocalizations.of(context)!.alreadyExists;
      case ExceptionMessagesEnum.resourceExhausted:
        return AppLocalizations.of(context)!.resourceExhausted;
      case ExceptionMessagesEnum.failedPrecondition:
        return AppLocalizations.of(context)!.failedPrecondition;
      case ExceptionMessagesEnum.aborted:
        return AppLocalizations.of(context)!.aborted;
      case ExceptionMessagesEnum.outOfRange:
        return AppLocalizations.of(context)!.outOfRange;
      case ExceptionMessagesEnum.unimplemented:
        return AppLocalizations.of(context)!.unimplemented;
      case ExceptionMessagesEnum.internal:
        return AppLocalizations.of(context)!.internal;
      case ExceptionMessagesEnum.dataLoss:
        return AppLocalizations.of(context)!.dataLoss;
      case ExceptionMessagesEnum.unauthenticated:
        return AppLocalizations.of(context)!.unauthenticated;
      case ExceptionMessagesEnum.deadlineExceeded:
        return AppLocalizations.of(context)!.deadlineExceeded;
      case ExceptionMessagesEnum.cancelled:
        return AppLocalizations.of(context)!.operationCancelled;

      // Storage specific
      case ExceptionMessagesEnum.objectNotFound:
        return AppLocalizations.of(context)!.objectNotFound;
      case ExceptionMessagesEnum.bucketNotFound:
        return AppLocalizations.of(context)!.bucketNotFound;
      case ExceptionMessagesEnum.projectNotFound:
        return AppLocalizations.of(context)!.projectNotFound;
      case ExceptionMessagesEnum.quotaExceededStorage:
        return AppLocalizations.of(context)!.quotaExceededStorage;
      case ExceptionMessagesEnum.unauthenticatedStorage:
        return AppLocalizations.of(context)!.unauthenticatedStorage;
      case ExceptionMessagesEnum.unauthorizedStorage:
        return AppLocalizations.of(context)!.unauthorizedStorage;
      case ExceptionMessagesEnum.retryLimitExceeded:
        return AppLocalizations.of(context)!.retryLimitExceeded;
      case ExceptionMessagesEnum.invalidChecksum:
        return AppLocalizations.of(context)!.invalidChecksum;
      case ExceptionMessagesEnum.canceled:
        return AppLocalizations.of(context)!.canceled;

      // Google Sign-In
      case ExceptionMessagesEnum.accountExistsWithDifferentCredential:
        return AppLocalizations.of(context)!
            .accountExistsWithDifferentCredential;
      case ExceptionMessagesEnum.invalidCredential:
        return AppLocalizations.of(context)!.invalidCredential;
      case ExceptionMessagesEnum.userCancelled:
        return AppLocalizations.of(context)!.userCancelled;
      case ExceptionMessagesEnum.signInFailed:
        return AppLocalizations.of(context)!.signInFailed;

      // Apple Sign-In
      case ExceptionMessagesEnum.appleSignInFailed:
        return AppLocalizations.of(context)!.appleSignInFailed;
      case ExceptionMessagesEnum.appleSignInCancelled:
        return AppLocalizations.of(context)!.appleSignInCancelled;
      case ExceptionMessagesEnum.appleSignInInvalidResponse:
        return AppLocalizations.of(context)!.appleSignInInvalidResponse;

      // Phone Auth
      case ExceptionMessagesEnum.invalidCode:
        return AppLocalizations.of(context)!.invalidCode;
      case ExceptionMessagesEnum.missingCode:
        return AppLocalizations.of(context)!.missingCode;
      case ExceptionMessagesEnum.missingVerificationId:
        return AppLocalizations.of(context)!.missingVerificationId;
      case ExceptionMessagesEnum.captchaCheckFailed:
        return AppLocalizations.of(context)!.captchaCheckFailed;
      case ExceptionMessagesEnum.invalidAppCredential:
        return AppLocalizations.of(context)!.invalidAppCredential;
      case ExceptionMessagesEnum.missingAppCredential:
        return AppLocalizations.of(context)!.missingAppCredential;

      // Network
      case ExceptionMessagesEnum.timeoutError:
        return AppLocalizations.of(context)!.timeoutError;
      case ExceptionMessagesEnum.noInternetConnection:
        return AppLocalizations.of(context)!.noInternetConnection;
      case ExceptionMessagesEnum.accountDeleted:
        return AppLocalizations.of(context)!.deleteAccount;
    }
  }
}
