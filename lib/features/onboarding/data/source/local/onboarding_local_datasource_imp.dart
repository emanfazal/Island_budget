import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:spender/features/onboarding/domain/data/onboarding_local_datasource.dart';
import 'package:spender/features/onboarding/domain/usecases/get_onboarding.dart';
import 'package:spender/features/onboarding/domain/usecases/set_onboarding.dart';
import 'package:spender/helpers/persistence/persistence_helper.dart';

@LazySingleton(as: OnboardingLocalDataSource)
class OnboardingLocalDataSourceImp implements OnboardingLocalDataSource {
  final Logger _logger;
  final PersistenceHelper _persistenceHelper;

  OnboardingLocalDataSourceImp({
    required Logger logger,
    required PersistenceHelper persistenceHelper,
  })  : _logger = logger,
        _persistenceHelper = persistenceHelper;
  final String _hasSeenOnboard = 'hasSeenOnboard';
////********** START METHODS **********////
  @override
  Future<GetOnboardingUsecaseOutput> getOnboarding(
      GetOnboardingUsecaseInput input) async {
    final hasSeenOnboard = await _persistenceHelper.getBool(_hasSeenOnboard);
    _logger.i('Got value $hasSeenOnboard from isOnboardSeen');
    return GetOnboardingUsecaseOutput(hasSeenOnboard: hasSeenOnboard ?? false);
  }

  /// [SaveSeenOnboardingUsecaseInput] is received to [saveSeenOnboarding] method as parameter
  /// [SaveSeenOnboardingUsecaseOutput] is returned from [saveSeenOnboarding] method
  @override
  Future<SetOnboardingUsecaseOutput> setOnboarding(
      SetOnboardingUsecaseInput input) async {
    await _persistenceHelper.saveBool(_hasSeenOnboard, true);
    _logger.i('Saving true to setOnboardSeen');
    return SetOnboardingUsecaseOutput();
  }

////********** END METHODS **********////
}
