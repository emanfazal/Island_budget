import 'package:injectable/injectable.dart';
import 'package:spender/features/theme/domain/data/theme_local_datasource.dart';
import 'package:spender/features/theme/domain/repository/theme_repository.dart';
import 'package:spender/features/theme/domain/usecases/get_theme.dart';
import 'package:spender/features/theme/domain/usecases/save_theme.dart';

@LazySingleton(as: ThemeRepository)
class ThemeRepositoryImp implements ThemeRepository {
////********** START VARIABLES **********////
  final ThemeLocalDataSource _themeLocalDataSource;
////********** END VARIABLES **********////

  ThemeRepositoryImp({
////********** START RECEIVE VALUES **********////
    required ThemeLocalDataSource themeLocalDataSource,
////********** END RECEIVE VALUES **********////
  }) :
////********** START SET VALUES **********////
        _themeLocalDataSource = themeLocalDataSource
////********** END SET VALUES **********////
  ;

////********** START METHODS **********////
  /// [SaveThemeUsecaseInput] is received to [saveTheme] method as parameter
  /// [SaveThemeUsecaseOutput] is returned from [saveTheme] method
  @override
  Future<SaveThemeUsecaseOutput> saveTheme(SaveThemeUsecaseInput input) async {
    return _themeLocalDataSource.saveTheme(input);
  }

  /// [GetThemeUsecaseInput] is received to [getTheme] method as parameter
  /// [GetThemeUsecaseOutput] is returned from [getTheme] method
  @override
  Future<GetThemeUsecaseOutput> getTheme(GetThemeUsecaseInput input) async {
    return _themeLocalDataSource.getTheme(input);
  }

////********** END METHODS **********////
}
