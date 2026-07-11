import 'package:injectable/injectable.dart';
import 'package:spender/features/theme/domain/repository/theme_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetThemeUsecaseInput extends Input {
  GetThemeUsecaseInput();
}

class GetThemeUsecaseOutput extends Output {
  final String themeName;
  GetThemeUsecaseOutput({
    required this.themeName,
  });
}

@lazySingleton
class GetThemeUsecase
    extends Usecase<GetThemeUsecaseInput, GetThemeUsecaseOutput> {
  final ThemeRepository _themeRepository;

  GetThemeUsecase({required ThemeRepository themeRepository})
      : _themeRepository = themeRepository;

  @override
  Future<GetThemeUsecaseOutput> call(GetThemeUsecaseInput input) async {
    return await _themeRepository.getTheme(input);
  }

  @override
  Stream<GetThemeUsecaseOutput> callStream(GetThemeUsecaseInput input) {
    throw UnimplementedError();
  }
}
