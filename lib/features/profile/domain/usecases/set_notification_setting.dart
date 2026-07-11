import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/models/notification_setting_model.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class SetNotificationSettingUsecaseInput extends Input {
  final NotificationSettingModel notificationSetting;
  SetNotificationSettingUsecaseInput({
    required this.notificationSetting,
  });
}

class SetNotificationSettingUsecaseOutput extends Output {
  final NotificationSettingModel notificationSetting;

  SetNotificationSettingUsecaseOutput({
    required this.notificationSetting,
  });
}

@lazySingleton
class SetNotificationSettingUsecase extends Usecase<
    SetNotificationSettingUsecaseInput, SetNotificationSettingUsecaseOutput> {
  final ProfileRepository _profileRepository;

  SetNotificationSettingUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<SetNotificationSettingUsecaseOutput> call(
      SetNotificationSettingUsecaseInput input) async {
    return await _profileRepository.setNotificationSetting(input);
  }

  @override
  Stream<SetNotificationSettingUsecaseOutput> callStream(
      SetNotificationSettingUsecaseInput input) {
    throw UnimplementedError();
  }
}
