import 'package:spender/features/onboarding/domain/usecases/get_onboarding.dart';
import 'package:spender/features/onboarding/domain/usecases/set_onboarding.dart';
import 'package:spender/infrastructure/datasource.dart' show DataSource;

////********** END IMPORTS **********////

abstract class OnboardingLocalDataSource extends DataSource {
  ////********** START METHODS **********////
  /// [SetOnboardingUsecaseInput] is received to [setOnboarding] method as parameter
  /// [SetOnboardingUsecaseOutput] is returned from [setOnboarding] method
  Future<SetOnboardingUsecaseOutput> setOnboarding(
      SetOnboardingUsecaseInput input);

  /// [GetOnboardingUsecaseInput] is received to [getOnboarding] method as parameter
  /// [GetOnboardingUsecaseOutput] is returned from [getOnboarding] method
  Future<GetOnboardingUsecaseOutput> getOnboarding(
      GetOnboardingUsecaseInput input);

////********** END METHODS **********////
}
