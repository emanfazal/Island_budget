import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/data/profile_local_datasource.dart';
import 'package:spender/features/profile/domain/data/profile_remote_datasource.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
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

////********** END IMPORTS **********////

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImp implements ProfileRepository {
////********** START VARIABLES **********////
  final ProfileLocalDataSource _profileLocalDataSource;
  final ProfileRemoteDataSource _profileRemoteDataSource;
////********** END VARIABLES **********////

  ProfileRepositoryImp({
////********** START RECEIVE VALUES **********////
    required ProfileLocalDataSource profileLocalDataSource,
    required ProfileRemoteDataSource profileRemoteDataSource,
////********** END RECEIVE VALUES **********////
  })  :
////********** START SET VALUES **********////
        _profileLocalDataSource = profileLocalDataSource,
        _profileRemoteDataSource = profileRemoteDataSource
////********** END SET VALUES **********////
  ;

////********** START METHODS **********////
  /// [GetLanguageUsecaseInput] is received to [getLanguage] method as parameter
  /// [GetLanguageUsecaseOutput] is returned from [getLanguage] method
  @override
  Future<GetLanguageUsecaseOutput> getLanguage(
      GetLanguageUsecaseInput input) async {
    return _profileLocalDataSource.getLanguage(input);
  }

  /// [SetLanguageUsecaseInput] is received to [setLanguage] method as parameter
  /// [SetLanguageUsecaseOutput] is returned from [setLanguage] method
  @override
  Future<SetLanguageUsecaseOutput> setLanguage(
      SetLanguageUsecaseInput input) async {
    return _profileLocalDataSource.setLanguage(input);
  }

  /// [LogoutUsecaseInput] is received to [logout] method as parameter
  /// [LogoutUsecaseOutput] is returned from [logout] method
  @override
  Future<LogoutUsecaseOutput> logout(LogoutUsecaseInput input) async {
    return _profileRemoteDataSource.logout(input);
  }

  /// [UpdateProfileUsecaseInput] is received to [updateProfile] method as parameter
  /// [UpdateProfileUsecaseOutput] is returned from [updateProfile] method
  @override
  Future<UpdateProfileUsecaseOutput> updateProfile(
      UpdateProfileUsecaseInput input) async {
    return _profileRemoteDataSource.updateProfile(input);
  }

  /// [CurrentUserUsecaseInput] is received to [currentUser] method as parameter
  /// [CurrentUserUsecaseOutput] is returned from [currentUser] method
  @override
  Future<CurrentUserUsecaseOutput> currentUser(
      CurrentUserUsecaseInput input) async {
    return _profileRemoteDataSource.currentUser(input);
  }

  /// [GetNotificationSettingUsecaseInput] is received to [getNotificationSetting] method as parameter
  /// [GetNotificationSettingUsecaseOutput] is returned from [getNotificationSetting] method
  @override
  Future<GetNotificationSettingUsecaseOutput> getNotificationSetting(
      GetNotificationSettingUsecaseInput input) async {
    return _profileRemoteDataSource.getNotificationSetting(input);
  }

  /// [SetNotificationSettingUsecaseInput] is received to [setNotificationSetting] method as parameter
  /// [SetNotificationSettingUsecaseOutput] is returned from [setNotificationSetting] method
  @override
  Future<SetNotificationSettingUsecaseOutput> setNotificationSetting(
      SetNotificationSettingUsecaseInput input) async {
    return _profileRemoteDataSource.setNotificationSetting(input);
  }

  /// [GetDocUsecaseInput] is received to [getDoc] method as parameter
  /// [GetDocUsecaseOutput] is returned from [getDoc] method
  @override
  Future<GetDocUsecaseOutput> getDoc(GetDocUsecaseInput input) async {
    return _profileRemoteDataSource.getDoc(input);
  }

  /// [SendFeedbackUsecaseInput] is received to [sendFeedback] method as parameter
  /// [SendFeedbackUsecaseOutput] is returned from [sendFeedback] method
  @override
  Future<SendFeedbackUsecaseOutput> sendFeedback(
      SendFeedbackUsecaseInput input) async {
    return _profileRemoteDataSource.sendFeedback(input);
  }

  /// [UpdatePasswordUsecaseInput] is received to [updatePassword] method as parameter
  /// [UpdatePasswordUsecaseOutput] is returned from [updatePassword] method
  @override
  Future<UpdatePasswordUsecaseOutput> updatePassword(
      UpdatePasswordUsecaseInput input) async {
    return _profileRemoteDataSource.updatePassword(input);
  }

  /// [SaveDeviceUsecaseInput] is received to [saveDevice] method as parameter
  /// [SaveDeviceUsecaseOutput] is returned from [saveDevice] method
  @override
  Future<SaveDeviceUsecaseOutput> saveDevice(
      SaveDeviceUsecaseInput input) async {
    return _profileRemoteDataSource.saveDevice(input);
  }

  /// [GetDevicesUsecaseInput] is received to [getDevices] method as parameter
  /// [GetDevicesUsecaseOutput] is returned from [getDevices] method
  @override
  Future<GetDevicesUsecaseOutput> getDevices(
      GetDevicesUsecaseInput input) async {
    return _profileRemoteDataSource.getDevices(input);
  }

  /// [GetIosDevicesUsecaseInput] is received to [getIosDevices] method as parameter
  /// [GetIosDevicesUsecaseOutput] is returned from [getIosDevices] method
  @override
  Future<GetIosDevicesUsecaseOutput> getIosDevices(
      GetIosDevicesUsecaseInput input) async {
    return _profileRemoteDataSource.getIosDevices(input);
  }

  /// [SaveIosDeviceUsecaseInput] is received to [saveIosDevice] method as parameter
  /// [SaveIosDeviceUsecaseOutput] is returned from [saveIosDevice] method
  @override
  Future<SaveIosDeviceUsecaseOutput> saveIosDevice(
      SaveIosDeviceUsecaseInput input) async {
    return _profileRemoteDataSource.saveIosDevice(input);
  }

  /// [DeleteDeviceUsecaseInput] is received to [deleteDevice] method as parameter
  /// [DeleteDeviceUsecaseOutput] is returned from [deleteDevice] method
  @override
  Future<DeleteDeviceUsecaseOutput> deleteDevice(
      DeleteDeviceUsecaseInput input) async {
    return _profileRemoteDataSource.deleteDevice(input);
  }

////********** END METHODS **********////
}
