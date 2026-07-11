import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/models/notification_setting_model.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetNotificationSettingUsecaseInput extends Input {
  final List<QueryFilterModel> filters;
  GetNotificationSettingUsecaseInput({
    required this.filters,
  });
}

class GetNotificationSettingUsecaseOutput extends Output {
  final NotificationSettingModel notificationSetting;
  GetNotificationSettingUsecaseOutput({
    required this.notificationSetting,
  });
}

@lazySingleton
class GetNotificationSettingUsecase extends Usecase<
    GetNotificationSettingUsecaseInput, GetNotificationSettingUsecaseOutput> {
  final ProfileRepository _profileRepository;

  GetNotificationSettingUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<GetNotificationSettingUsecaseOutput> call(
      GetNotificationSettingUsecaseInput input) async {
    return await _profileRepository.getNotificationSetting(input);
  }

  @override
  Stream<GetNotificationSettingUsecaseOutput> callStream(
      GetNotificationSettingUsecaseInput input) {
    throw UnimplementedError();
  }
}
