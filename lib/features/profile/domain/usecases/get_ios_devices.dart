import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/models/ios_device_model.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetIosDevicesUsecaseInput extends Input {
  final List<QueryFilterModel> filters;
  GetIosDevicesUsecaseInput({
    required this.filters,
  });
}

class GetIosDevicesUsecaseOutput extends Output {
  final List<IosDeviceModel> devices;
  GetIosDevicesUsecaseOutput({required this.devices});
}

@lazySingleton
class GetIosDevicesUsecase
    extends Usecase<GetIosDevicesUsecaseInput, GetIosDevicesUsecaseOutput> {
  final ProfileRepository _profileRepository;

  GetIosDevicesUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<GetIosDevicesUsecaseOutput> call(
      GetIosDevicesUsecaseInput input) async {
    return await _profileRepository.getIosDevices(input);
  }

  @override
  Stream<GetIosDevicesUsecaseOutput> callStream(
      GetIosDevicesUsecaseInput input) {
    throw UnimplementedError();
  }
}
