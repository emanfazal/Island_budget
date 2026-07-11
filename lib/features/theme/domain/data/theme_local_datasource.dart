import 'package:spender/features/theme/domain/usecases/get_theme.dart';
import 'package:spender/features/theme/domain/usecases/save_theme.dart';
import 'package:spender/infrastructure/datasource.dart';

////********** END IMPORTS **********////

abstract class ThemeLocalDataSource extends DataSource {
  ////********** START METHODS **********////
  /// [SaveThemeUsecaseInput] is received to [saveTheme] method as parameter
  /// [SaveThemeUsecaseOutput] is returned from [saveTheme] method
  Future<SaveThemeUsecaseOutput> saveTheme(SaveThemeUsecaseInput input);

  /// [GetThemeUsecaseInput] is received to [getTheme] method as parameter
  /// [GetThemeUsecaseOutput] is returned from [getTheme] method
  Future<GetThemeUsecaseOutput> getTheme(GetThemeUsecaseInput input);

////********** END METHODS **********////
}
