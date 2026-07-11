import 'package:injectable/injectable.dart';
import 'package:spender/features/onboarding/domain/repository/onboarding_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetOnboardingUsecaseInput extends Input {
  GetOnboardingUsecaseInput();
}

class GetOnboardingUsecaseOutput extends Output {
  final bool hasSeenOnboard;
  GetOnboardingUsecaseOutput({
    required this.hasSeenOnboard,
  });
}

@lazySingleton
class GetOnboardingUsecase
    extends Usecase<GetOnboardingUsecaseInput, GetOnboardingUsecaseOutput> {
  final OnboardingRepository _onboardingRepository;

  GetOnboardingUsecase({required OnboardingRepository onboardingRepository})
      : _onboardingRepository = onboardingRepository;

  @override
  Future<GetOnboardingUsecaseOutput> call(
      GetOnboardingUsecaseInput input) async {
    return await _onboardingRepository.getOnboarding(input);
  }

  @override
  Stream<GetOnboardingUsecaseOutput> callStream(
      GetOnboardingUsecaseInput input) {
    throw UnimplementedError();
  }
}
