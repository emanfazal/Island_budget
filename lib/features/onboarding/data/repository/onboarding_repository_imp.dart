import 'package:injectable/injectable.dart';
import 'package:spender/features/onboarding/domain/data/onboarding_local_datasource.dart';
import 'package:spender/features/onboarding/domain/repository/onboarding_repository.dart';
import 'package:spender/features/onboarding/domain/usecases/get_onboarding.dart';
import 'package:spender/features/onboarding/domain/usecases/set_onboarding.dart';

////********** END IMPORTS **********////

@LazySingleton(as: OnboardingRepository)
class OnboardingRepositoryImp implements OnboardingRepository {
////********** START VARIABLES **********////
  final OnboardingLocalDataSource _onboardingLocalDataSource;
////********** END VARIABLES **********////

  OnboardingRepositoryImp({
////********** START RECEIVE VALUES **********////
    required OnboardingLocalDataSource onboardingLocalDataSource,
////********** END RECEIVE VALUES **********////
  }) :
////********** START SET VALUES **********////
        _onboardingLocalDataSource = onboardingLocalDataSource
////********** END SET VALUES **********////
  ;

////********** START METHODS **********////
  /// [SetOnboardingUsecaseInput] is received to [setOnboarding] method as parameter
  /// [SetOnboardingUsecaseOutput] is returned from [setOnboarding] method
  @override
  Future<SetOnboardingUsecaseOutput> setOnboarding(
      SetOnboardingUsecaseInput input) async {
    return _onboardingLocalDataSource.setOnboarding(input);
  }

  /// [GetOnboardingUsecaseInput] is received to [getOnboarding] method as parameter
  /// [GetOnboardingUsecaseOutput] is returned from [getOnboarding] method
  @override
  Future<GetOnboardingUsecaseOutput> getOnboarding(
      GetOnboardingUsecaseInput input) async {
    return _onboardingLocalDataSource.getOnboarding(input);
  }

////********** END METHODS **********////
}
