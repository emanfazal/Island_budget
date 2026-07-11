import 'package:spender/features/profile/domain/usecases/get_language.dart';
import 'package:spender/features/profile/domain/usecases/set_language.dart';
import 'package:spender/infrastructure/datasource.dart';

////********** END IMPORTS **********////

abstract class ProfileLocalDataSource extends DataSource {
  ////********** START METHODS **********////
  /// [GetLanguageUsecaseInput] is received to [getLanguage] method as parameter
  /// [GetLanguageUsecaseOutput] is returned from [getLanguage] method
  Future<GetLanguageUsecaseOutput> getLanguage(GetLanguageUsecaseInput input);

  /// [SetLanguageUsecaseInput] is received to [setLanguage] method as parameter
  /// [SetLanguageUsecaseOutput] is returned from [setLanguage] method
  Future<SetLanguageUsecaseOutput> setLanguage(SetLanguageUsecaseInput input);

////********** END METHODS **********////
}
