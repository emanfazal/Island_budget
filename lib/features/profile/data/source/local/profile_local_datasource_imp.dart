import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:spender/features/profile/domain/data/profile_local_datasource.dart';
import 'package:spender/features/profile/domain/usecases/get_language.dart';
import 'package:spender/features/profile/domain/usecases/set_language.dart';
import 'package:spender/helpers/persistence/persistence_helper.dart';
////********** END IMPORTS **********////

@LazySingleton(as: ProfileLocalDataSource)
class ProfileLocalDataSourceImp implements ProfileLocalDataSource {
  final Logger _logger;
  final PersistenceHelper _persistenceHelper;

  ProfileLocalDataSourceImp({
    required Logger logger,
    required PersistenceHelper persistenceHelper,
  })  : _logger = logger,
        _persistenceHelper = persistenceHelper;
  final String _languageValue = '_languageValue';

////********** START METHODS **********////
  @override
  Future<SetLanguageUsecaseOutput> setLanguage(
      SetLanguageUsecaseInput input) async {
    await _persistenceHelper.saveString(_languageValue, input.languageCode);
    _logger.i('Saving $input to languageCode');
    return SetLanguageUsecaseOutput();
  }

  /// [GetLanguageUsecaseInput] is received to [getLanguage] method as parameter
  /// [GetLanguageUsecaseOutput] is returned from [getLanguage] method
  @override
  Future<GetLanguageUsecaseOutput> getLanguage(
      GetLanguageUsecaseInput input) async {
    final languageCode = await _persistenceHelper.getString(_languageValue);
    _logger.i('Got value $languageCode from languageCode');
    return GetLanguageUsecaseOutput(languageCode: languageCode ?? "en");
  }

////********** END METHODS **********////
}
