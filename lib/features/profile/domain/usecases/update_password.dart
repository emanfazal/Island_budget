import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class UpdatePasswordUsecaseInput extends Input {
  final String oldPassword;
  final String newPassword;
  UpdatePasswordUsecaseInput({
    required this.oldPassword,
    required this.newPassword,
  });
}

class UpdatePasswordUsecaseOutput extends Output {
  UpdatePasswordUsecaseOutput();
}

@lazySingleton
class UpdatePasswordUsecase
    extends Usecase<UpdatePasswordUsecaseInput, UpdatePasswordUsecaseOutput> {
  final ProfileRepository _profileRepository;

  UpdatePasswordUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<UpdatePasswordUsecaseOutput> call(
      UpdatePasswordUsecaseInput input) async {
    return await _profileRepository.updatePassword(input);
  }

  @override
  Stream<UpdatePasswordUsecaseOutput> callStream(
      UpdatePasswordUsecaseInput input) {
    throw UnimplementedError();
  }
}
