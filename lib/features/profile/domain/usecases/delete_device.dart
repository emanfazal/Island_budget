import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class DeleteDeviceUsecaseInput extends Input {
  final String deviceId;
  DeleteDeviceUsecaseInput({
    required this.deviceId,
  });
}

class DeleteDeviceUsecaseOutput extends Output {
  DeleteDeviceUsecaseOutput();
}

@lazySingleton
class DeleteDeviceUsecase
    extends Usecase<DeleteDeviceUsecaseInput, DeleteDeviceUsecaseOutput> {
  final ProfileRepository _profileRepository;

  DeleteDeviceUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<DeleteDeviceUsecaseOutput> call(DeleteDeviceUsecaseInput input) async {
    return await _profileRepository.deleteDevice(input);
  }

  @override
  Stream<DeleteDeviceUsecaseOutput> callStream(DeleteDeviceUsecaseInput input) {
    throw UnimplementedError();
  }
}
