import 'package:spender/features/profile/domain/usecases/current_user.dart';
import 'package:spender/features/profile/domain/usecases/delete_device.dart';
import 'package:spender/features/profile/domain/usecases/get_devices.dart';
import 'package:spender/features/profile/domain/usecases/get_doc.dart';
import 'package:spender/features/profile/domain/usecases/get_ios_devices.dart';
import 'package:spender/features/profile/domain/usecases/get_language.dart';
import 'package:spender/features/profile/domain/usecases/get_notification_setting.dart';
import 'package:spender/features/profile/domain/usecases/logout.dart';
import 'package:spender/features/profile/domain/usecases/save_device.dart';
import 'package:spender/features/profile/domain/usecases/save_ios_device.dart';
import 'package:spender/features/profile/domain/usecases/send_feedback.dart';
import 'package:spender/features/profile/domain/usecases/set_language.dart';
import 'package:spender/features/profile/domain/usecases/set_notification_setting.dart';
import 'package:spender/features/profile/domain/usecases/update_password.dart';
import 'package:spender/features/profile/domain/usecases/update_profile.dart';
import 'package:spender/infrastructure/repository.dart';

////********** END IMPORTS **********////

abstract class ProfileRepository extends Repository {
////********** START METHODS **********////
  /// [GetLanguageUsecaseInput] is received to [getLanguage] method as parameter
  /// [GetLanguageUsecaseOutput] is returned from [getLanguage] method
  Future<GetLanguageUsecaseOutput> getLanguage(GetLanguageUsecaseInput input);

  /// [SetLanguageUsecaseInput] is received to [setLanguage] method as parameter
  /// [SetLanguageUsecaseOutput] is returned from [setLanguage] method
  Future<SetLanguageUsecaseOutput> setLanguage(SetLanguageUsecaseInput input);

  /// [LogoutUsecaseInput] is received to [logout] method as parameter
  /// [LogoutUsecaseOutput] is returned from [logout] method
  Future<LogoutUsecaseOutput> logout(LogoutUsecaseInput input);

  /// [UpdateProfileUsecaseInput] is received to [updateProfile] method as parameter
  /// [UpdateProfileUsecaseOutput] is returned from [updateProfile] method
  Future<UpdateProfileUsecaseOutput> updateProfile(
      UpdateProfileUsecaseInput input);

  /// [CurrentUserUsecaseInput] is received to [currentUser] method as parameter
  /// [CurrentUserUsecaseOutput] is returned from [currentUser] method
  Future<CurrentUserUsecaseOutput> currentUser(CurrentUserUsecaseInput input);

  /// [GetNotificationSettingUsecaseInput] is received to [getNotificationSetting] method as parameter
  /// [GetNotificationSettingUsecaseOutput] is returned from [getNotificationSetting] method
  Future<GetNotificationSettingUsecaseOutput> getNotificationSetting(
      GetNotificationSettingUsecaseInput input);

  /// [SetNotificationSettingUsecaseInput] is received to [setNotificationSetting] method as parameter
  /// [SetNotificationSettingUsecaseOutput] is returned from [setNotificationSetting] method
  Future<SetNotificationSettingUsecaseOutput> setNotificationSetting(
      SetNotificationSettingUsecaseInput input);

  /// [GetDocUsecaseInput] is received to [getDoc] method as parameter
  /// [GetDocUsecaseOutput] is returned from [getDoc] method
  Future<GetDocUsecaseOutput> getDoc(GetDocUsecaseInput input);

  /// [SendFeedbackUsecaseInput] is received to [sendFeedback] method as parameter
  /// [SendFeedbackUsecaseOutput] is returned from [sendFeedback] method
  Future<SendFeedbackUsecaseOutput> sendFeedback(
      SendFeedbackUsecaseInput input);

  /// [UpdatePasswordUsecaseInput] is received to [updatePassword] method as parameter
  /// [UpdatePasswordUsecaseOutput] is returned from [updatePassword] method
  Future<UpdatePasswordUsecaseOutput> updatePassword(
      UpdatePasswordUsecaseInput input);

  /// [SaveDeviceUsecaseInput] is received to [saveDevice] method as parameter
  /// [SaveDeviceUsecaseOutput] is returned from [saveDevice] method
  Future<SaveDeviceUsecaseOutput> saveDevice(SaveDeviceUsecaseInput input);

  /// [GetDevicesUsecaseInput] is received to [getDevices] method as parameter
  /// [GetDevicesUsecaseOutput] is returned from [getDevices] method
  Future<GetDevicesUsecaseOutput> getDevices(GetDevicesUsecaseInput input);

  /// [GetIosDevicesUsecaseInput] is received to [getIosDevices] method as parameter
  /// [GetIosDevicesUsecaseOutput] is returned from [getIosDevices] method
  Future<GetIosDevicesUsecaseOutput> getIosDevices(
      GetIosDevicesUsecaseInput input);

  /// [SaveIosDeviceUsecaseInput] is received to [saveIosDevice] method as parameter
  /// [SaveIosDeviceUsecaseOutput] is returned from [saveIosDevice] method
  Future<SaveIosDeviceUsecaseOutput> saveIosDevice(
      SaveIosDeviceUsecaseInput input);

  /// [DeleteDeviceUsecaseInput] is received to [deleteDevice] method as parameter
  /// [DeleteDeviceUsecaseOutput] is returned from [deleteDevice] method
  Future<DeleteDeviceUsecaseOutput> deleteDevice(
      DeleteDeviceUsecaseInput input);

////********** END METHODS **********////
}
