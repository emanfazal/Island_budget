import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class SetLanguageUsecaseInput extends Input {
  final String languageCode;

  SetLanguageUsecaseInput({
    required this.languageCode,
  });
}

class SetLanguageUsecaseOutput extends Output {
  SetLanguageUsecaseOutput();
}

@lazySingleton
class SetLanguageUsecase
    extends Usecase<SetLanguageUsecaseInput, SetLanguageUsecaseOutput> {
  final ProfileRepository _profileRepository;

  SetLanguageUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<SetLanguageUsecaseOutput> call(SetLanguageUsecaseInput input) async {
    return await _profileRepository.setLanguage(input);
  }

  @override
  Stream<SetLanguageUsecaseOutput> callStream(SetLanguageUsecaseInput input) {
    throw UnimplementedError();
  }
}
