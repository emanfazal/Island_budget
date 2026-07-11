import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetLanguageUsecaseInput extends Input {
  GetLanguageUsecaseInput();
}

class GetLanguageUsecaseOutput extends Output {
  final String languageCode;

  GetLanguageUsecaseOutput({
    required this.languageCode,
  });
}

@lazySingleton
class GetLanguageUsecase
    extends Usecase<GetLanguageUsecaseInput, GetLanguageUsecaseOutput> {
  final ProfileRepository _profileRepository;

  GetLanguageUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<GetLanguageUsecaseOutput> call(GetLanguageUsecaseInput input) async {
    return await _profileRepository.getLanguage(input);
  }

  @override
  Stream<GetLanguageUsecaseOutput> callStream(GetLanguageUsecaseInput input) {
    throw UnimplementedError();
  }
}
