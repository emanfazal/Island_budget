import 'package:flutter/material.dart';
import 'package:spender/features/onboarding/domain/usecases/get_onboarding.dart';
import 'package:spender/features/onboarding/domain/usecases/set_onboarding.dart';
import 'package:spender/util/di/di.dart';

class OnboardingProvider extends ChangeNotifier {
  Future<bool> hasSeenOnboarding() async {
    final isSeenOnboardUsecase = sl<GetOnboardingUsecase>();
    final output = await isSeenOnboardUsecase(GetOnboardingUsecaseInput());
    return output.hasSeenOnboard;
  }

  Future<void> setSeenOnboarding() async {
    final setSeenOnboardUsecase = sl<SetOnboardingUsecase>();
    await setSeenOnboardUsecase(SetOnboardingUsecaseInput());
  }
}
