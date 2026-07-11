import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class LogoutUsecaseInput extends Input {
  LogoutUsecaseInput();
}

class LogoutUsecaseOutput extends Output {
  LogoutUsecaseOutput();
}

@lazySingleton
class LogoutUsecase extends Usecase<LogoutUsecaseInput, LogoutUsecaseOutput> {
  final ProfileRepository _profileRepository;

  LogoutUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<LogoutUsecaseOutput> call(LogoutUsecaseInput input) async {
    return await _profileRepository.logout(input);
  }

  @override
  Stream<LogoutUsecaseOutput> callStream(LogoutUsecaseInput input) {
    throw UnimplementedError();
  }
}
