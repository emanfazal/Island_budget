import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/features/profile/domain/data/profile_remote_datasource.dart';
import 'package:spender/features/profile/domain/models/android_device_model.dart';
import 'package:spender/features/profile/domain/models/ios_device_model.dart';
import 'package:spender/features/profile/domain/models/notification_setting_model.dart';
import 'package:spender/features/profile/domain/usecases/current_user.dart';
import 'package:spender/features/profile/domain/usecases/delete_device.dart';
import 'package:spender/features/profile/domain/usecases/get_devices.dart';
import 'package:spender/features/profile/domain/usecases/get_doc.dart';
import 'package:spender/features/profile/domain/usecases/get_ios_devices.dart';
import 'package:spender/features/profile/domain/usecases/get_notification_setting.dart';
import 'package:spender/features/profile/domain/usecases/logout.dart';
import 'package:spender/features/profile/domain/usecases/save_device.dart';
import 'package:spender/features/profile/domain/usecases/save_ios_device.dart';
import 'package:spender/features/profile/domain/usecases/send_feedback.dart';
import 'package:spender/features/profile/domain/usecases/set_notification_setting.dart';
import 'package:spender/features/profile/domain/usecases/update_password.dart';
import 'package:spender/features/profile/domain/usecases/update_profile.dart';
import 'package:spender/helpers/network_call_helper/network_call_helper.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/exceptions/message_exception.dart';

////********** END IMPORTS **********////

@LazySingleton(as: ProfileRemoteDataSource)
class ProfileRemoteDataSourceImp implements ProfileRemoteDataSource {
  final Logger _logger;
  final NetworkCallHelper _networkCallHelper;

  ProfileRemoteDataSourceImp({
    required Logger logger,
    required NetworkCallHelper networkCallHelper,
  })  : _logger = logger,
        _networkCallHelper = networkCallHelper;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
////********** START METHODS **********////
  @override
  Future<LogoutUsecaseOutput> logout(LogoutUsecaseInput input) async {
    try {
      await _networkCallHelper.signOut();
      return LogoutUsecaseOutput();
    } on MessageException catch (e) {
      _logger.e(e.messageEnum);
      rethrow;
    } catch (e) {
      _logger.e(e.toString());
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [UpdateProfileUsecaseInput] is received to [updateProfile] method as parameter
  /// [UpdateProfileUsecaseOutput] is returned from [updateProfile] method
  @override
  Future<UpdateProfileUsecaseOutput> updateProfile(
      UpdateProfileUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "users",
        docIds: [FirebaseAuth.instance.currentUser?.uid ?? ""],
        data: input.user.toJson(),
        merge: true,
      );
      if (input.image != null) {
        final url = await _networkCallHelper.uploadFile(
          storagePath: "users/${FirebaseAuth.instance.currentUser?.uid ?? ""}",
          localFilePath: input.image!.path,
        );
        await _networkCallHelper.setDocument(
          collectionPath: "users",
          docIds: [FirebaseAuth.instance.currentUser?.uid ?? ""],
          data: {"imageUrl": url},
          merge: true,
        );
      }
      _logger.i("Update profile response: $response");
      return UpdateProfileUsecaseOutput();
    } on MessageException catch (e) {
      _logger.i("Error at update profile: ${e.messageEnum}");
      rethrow;
    }
  }

  /// [CurrentUserUsecaseInput] is received to [currentUser] method as parameter
  /// [CurrentUserUsecaseOutput] is returned from [currentUser] method
  @override
  Future<CurrentUserUsecaseOutput> currentUser(
      CurrentUserUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.getCurrentUser(
        collectionPath: "users",
      );
      UserModel? user;
      if (response != null) {
        user = UserModel.fromJson(response);
      }
      _logger.i("Get current driver response: $response");
      return CurrentUserUsecaseOutput(user: user!);
    } on MessageException catch (e) {
      _logger.i("Error at get current driver: ${e.messageEnum}");
      rethrow;
    }
  }

  /// [GetNotificationSettingUsecaseInput] is received to [getNotificationSetting] method as parameter
  /// [GetNotificationSettingUsecaseOutput] is returned from [getNotificationSetting] method
  @override
  Future<GetNotificationSettingUsecaseOutput> getNotificationSetting(
      GetNotificationSettingUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.queryDocuments(
        collectionPath: firestore.collection("notification_settings"),
        filters: input.filters,
      );
      final docs = response.docs.map((e) => e.data()).toList();
      final notificationSetting = docs.isNotEmpty
          ? NotificationSettingModel.fromJson(docs.first)
          : NotificationSettingModel();
      _logger.i("Get notification setting response: $notificationSetting");
      return GetNotificationSettingUsecaseOutput(
          notificationSetting: notificationSetting);
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [SetNotificationSettingUsecaseInput] is received to [setNotificationSetting] method as parameter
  /// [SetNotificationSettingUsecaseOutput] is returned from [setNotificationSetting] method
  @override
  Future<SetNotificationSettingUsecaseOutput> setNotificationSetting(
      SetNotificationSettingUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "notification_settings",
        docIds: [
          if (input.notificationSetting.id != null)
            input.notificationSetting.id!
        ],
        data: input.notificationSetting.toJson(),
        merge: input.notificationSetting.id != null,
      );

      _logger.i("Added notification setting response id: $response");
      final notificaionSetting =
          input.notificationSetting.copyWith(id: response);
      return SetNotificationSettingUsecaseOutput(
        notificationSetting: notificaionSetting,
      );
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [GetDocUsecaseInput] is received to [getDoc] method as parameter
  /// [GetDocUsecaseOutput] is returned from [getDoc] method
  @override
  Future<GetDocUsecaseOutput> getDoc(GetDocUsecaseInput input) async {
    try {
      final response = await _networkCallHelper
          .getDocument(collectionPath: 'docs', docIds: [input.docId]);
      _logger.i("Get doc response: $response");
      final docData = response?["en"];
      return GetDocUsecaseOutput(docData: docData);
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [SendFeedbackUsecaseInput] is received to [sendFeedback] method as parameter
  /// [SendFeedbackUsecaseOutput] is returned from [sendFeedback] method
  @override
  Future<SendFeedbackUsecaseOutput> sendFeedback(
      SendFeedbackUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "feedback",
        docIds: [],
        data: {
          "userId": input.userId,
          "message": input.message,
          "submittedAt": FieldValue.serverTimestamp()
        },
      );
      _logger.i("Added feedback response id: $response");
      return SendFeedbackUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [UpdatePasswordUsecaseInput] is received to [updatePassword] method as parameter
  /// [UpdatePasswordUsecaseOutput] is returned from [updatePassword] method
  @override
  Future<UpdatePasswordUsecaseOutput> updatePassword(
      UpdatePasswordUsecaseInput input) async {
    try {
      await _networkCallHelper.updatePassword(
        password: input.oldPassword,
        newPassword: input.newPassword,
      );
      _logger.i("Update password done");
      return UpdatePasswordUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [SaveDeviceUsecaseInput] is received to [saveDevice] method as parameter
  /// [SaveDeviceUsecaseOutput] is returned from [saveDevice] method
  @override
  Future<SaveDeviceUsecaseOutput> saveDevice(
      SaveDeviceUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "devices",
        docIds: [input.device.deviceId ?? ""],
        data: input.device.toJson(),
      );
      _logger.i("Added device response id: $response");
      return SaveDeviceUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [GetDevicesUsecaseInput] is received to [getDevices] method as parameter
  /// [GetDevicesUsecaseOutput] is returned from [getDevices] method
  @override
  Future<GetDevicesUsecaseOutput> getDevices(
      GetDevicesUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.queryDocuments(
          collectionPath: firestore.collection("devices"),
          filters: input.filters);
      _logger.i("Get devices response: $response");
      final docs = response.docs.map((e) => e.data()).toList();
      final devices = docs.map((e) => AndroidDeviceModel.fromJson(e)).toList();
      return GetDevicesUsecaseOutput(devices: devices);
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [GetIosDevicesUsecaseInput] is received to [getIosDevices] method as parameter
  /// [GetIosDevicesUsecaseOutput] is returned from [getIosDevices] method
  @override
  Future<GetIosDevicesUsecaseOutput> getIosDevices(
      GetIosDevicesUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.queryDocuments(
          collectionPath: firestore.collection("ios_devices"),
          filters: input.filters);
      _logger.i("Get ios devices response: $response");
      final docs = response.docs.map((e) => e.data()).toList();
      final devices = docs.map((e) => IosDeviceModel.fromJson(e)).toList();
      return GetIosDevicesUsecaseOutput(devices: devices);
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [SaveIosDeviceUsecaseInput] is received to [saveIosDevice] method as parameter
  /// [SaveIosDeviceUsecaseOutput] is returned from [saveIosDevice] method
  @override
  Future<SaveIosDeviceUsecaseOutput> saveIosDevice(
      SaveIosDeviceUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "ios_devices",
        docIds: [],
        data: input.device.toJson(),
      );
      _logger.i("Added ios device response id: $response");
      return SaveIosDeviceUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [DeleteDeviceUsecaseInput] is received to [deleteDevice] method as parameter
  /// [DeleteDeviceUsecaseOutput] is returned from [deleteDevice] method
  @override
  Future<DeleteDeviceUsecaseOutput> deleteDevice(
      DeleteDeviceUsecaseInput input) async {
    try {
      await _networkCallHelper.deleteDocument(
        collectionPath: "devices",
        docIds: [input.deviceId],
      );
      _logger.i("Delete device done");
      return DeleteDeviceUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

////********** END METHODS **********////
}
