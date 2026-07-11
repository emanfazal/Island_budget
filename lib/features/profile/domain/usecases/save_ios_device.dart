import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/models/ios_device_model.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class SaveIosDeviceUsecaseInput extends Input {
  final IosDeviceModel device;
  SaveIosDeviceUsecaseInput({required this.device});
}

class SaveIosDeviceUsecaseOutput extends Output {
  SaveIosDeviceUsecaseOutput();
}

@lazySingleton
class SaveIosDeviceUsecase
    extends Usecase<SaveIosDeviceUsecaseInput, SaveIosDeviceUsecaseOutput> {
  final ProfileRepository _profileRepository;

  SaveIosDeviceUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<SaveIosDeviceUsecaseOutput> call(
      SaveIosDeviceUsecaseInput input) async {
    return await _profileRepository.saveIosDevice(input);
  }

  @override
  Stream<SaveIosDeviceUsecaseOutput> callStream(
      SaveIosDeviceUsecaseInput input) {
    throw UnimplementedError();
  }
}
