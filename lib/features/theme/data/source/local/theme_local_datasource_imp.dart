import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:spender/features/theme/domain/data/theme_local_datasource.dart';
import 'package:spender/features/theme/domain/usecases/get_theme.dart';
import 'package:spender/features/theme/domain/usecases/save_theme.dart';
import 'package:spender/features/theme/presentation/enums/app_theme_enum.dart';
import 'package:spender/helpers/persistence/persistence_helper.dart';

@LazySingleton(as: ThemeLocalDataSource)
class ThemeLocalDataSourceImp implements ThemeLocalDataSource {
  final Logger _logger;
  final PersistenceHelper _persistenceHelper;

  ThemeLocalDataSourceImp({
    required Logger logger,
    required PersistenceHelper persistenceHelper,
  })  : _logger = logger,
        _persistenceHelper = persistenceHelper;
  final String _theme = 'theme';
////********** START METHODS **********////
  @override
  Future<SaveThemeUsecaseOutput> saveTheme(SaveThemeUsecaseInput input) async {
    await _persistenceHelper.saveString(_theme, input.themeName);
    _logger.i('Saving true to theme');
    return SaveThemeUsecaseOutput();
  }

  /// [GetThemeUsecaseInput] is received to [getTheme] method as parameter
  /// [GetThemeUsecaseOutput] is returned from [getTheme] method
  @override
  Future<GetThemeUsecaseOutput> getTheme(GetThemeUsecaseInput input) async {
    final theme = await _persistenceHelper.getString(_theme);
    _logger.i('Got value $theme from theme');
    return GetThemeUsecaseOutput(themeName: theme ?? AppThemeEnum.dark.name);
  }

////********** END METHODS **********////
}
