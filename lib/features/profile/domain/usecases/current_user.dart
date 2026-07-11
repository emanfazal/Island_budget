import 'package:injectable/injectable.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class CurrentUserUsecaseInput extends Input {
  CurrentUserUsecaseInput();
}

class CurrentUserUsecaseOutput extends Output {
  final UserModel user;
  CurrentUserUsecaseOutput({
    required this.user,
  });
}

@lazySingleton
class CurrentUserUsecase
    extends Usecase<CurrentUserUsecaseInput, CurrentUserUsecaseOutput> {
  final ProfileRepository _profileRepository;

  CurrentUserUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<CurrentUserUsecaseOutput> call(CurrentUserUsecaseInput input) async {
    return await _profileRepository.currentUser(input);
  }

  @override
  Stream<CurrentUserUsecaseOutput> callStream(CurrentUserUsecaseInput input) {
    throw UnimplementedError();
  }
}
