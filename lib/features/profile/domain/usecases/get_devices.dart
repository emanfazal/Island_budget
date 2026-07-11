import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/models/android_device_model.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetDevicesUsecaseInput extends Input {
  final List<QueryFilterModel> filters;
  GetDevicesUsecaseInput({
    required this.filters,
  });
}

class GetDevicesUsecaseOutput extends Output {
  List<AndroidDeviceModel> devices;
  GetDevicesUsecaseOutput({
    required this.devices,
  });
}

@lazySingleton
class GetDevicesUsecase
    extends Usecase<GetDevicesUsecaseInput, GetDevicesUsecaseOutput> {
  final ProfileRepository _profileRepository;

  GetDevicesUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<GetDevicesUsecaseOutput> call(GetDevicesUsecaseInput input) async {
    return await _profileRepository.getDevices(input);
  }

  @override
  Stream<GetDevicesUsecaseOutput> callStream(GetDevicesUsecaseInput input) {
    throw UnimplementedError();
  }
}
