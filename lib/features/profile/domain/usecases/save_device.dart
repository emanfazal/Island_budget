import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/models/android_device_model.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class SaveDeviceUsecaseInput extends Input {
  AndroidDeviceModel device;
  SaveDeviceUsecaseInput({
    required this.device,
  });
}

class SaveDeviceUsecaseOutput extends Output {
  SaveDeviceUsecaseOutput();
}

@lazySingleton
class SaveDeviceUsecase
    extends Usecase<SaveDeviceUsecaseInput, SaveDeviceUsecaseOutput> {
  final ProfileRepository _profileRepository;

  SaveDeviceUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<SaveDeviceUsecaseOutput> call(SaveDeviceUsecaseInput input) async {
    return await _profileRepository.saveDevice(input);
  }

  @override
  Stream<SaveDeviceUsecaseOutput> callStream(SaveDeviceUsecaseInput input) {
    throw UnimplementedError();
  }
}
