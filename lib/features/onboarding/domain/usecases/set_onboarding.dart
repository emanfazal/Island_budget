import 'package:injectable/injectable.dart';
import 'package:spender/features/onboarding/domain/repository/onboarding_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class SetOnboardingUsecaseInput extends Input {
  SetOnboardingUsecaseInput();
}

class SetOnboardingUsecaseOutput extends Output {
  SetOnboardingUsecaseOutput();
}

@lazySingleton
class SetOnboardingUsecase
    extends Usecase<SetOnboardingUsecaseInput, SetOnboardingUsecaseOutput> {
  final OnboardingRepository _onboardingRepository;

  SetOnboardingUsecase({required OnboardingRepository onboardingRepository})
      : _onboardingRepository = onboardingRepository;

  @override
  Future<SetOnboardingUsecaseOutput> call(
      SetOnboardingUsecaseInput input) async {
    return await _onboardingRepository.setOnboarding(input);
  }

  @override
  Stream<SetOnboardingUsecaseOutput> callStream(
      SetOnboardingUsecaseInput input) {
    throw UnimplementedError();
  }
}
