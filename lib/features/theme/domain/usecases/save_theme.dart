import 'package:injectable/injectable.dart';
import 'package:spender/features/theme/domain/repository/theme_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class SaveThemeUsecaseInput extends Input {
  final String themeName;
  SaveThemeUsecaseInput({
    required this.themeName,
  });
}

class SaveThemeUsecaseOutput extends Output {
  SaveThemeUsecaseOutput();
}

@lazySingleton
class SaveThemeUsecase
    extends Usecase<SaveThemeUsecaseInput, SaveThemeUsecaseOutput> {
  final ThemeRepository _themeRepository;

  SaveThemeUsecase({required ThemeRepository themeRepository})
      : _themeRepository = themeRepository;

  @override
  Future<SaveThemeUsecaseOutput> call(SaveThemeUsecaseInput input) async {
    return await _themeRepository.saveTheme(input);
  }

  @override
  Stream<SaveThemeUsecaseOutput> callStream(SaveThemeUsecaseInput input) {
    throw UnimplementedError();
  }
}
