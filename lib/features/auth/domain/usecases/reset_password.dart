import 'package:injectable/injectable.dart';
import 'package:spender/features/auth/domain/repository/auth_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class ResetPasswordUsecaseInput extends Input {
  final String email;
  ResetPasswordUsecaseInput({
    required this.email,
  });
}

class ResetPasswordUsecaseOutput extends Output {
  ResetPasswordUsecaseOutput();
}

@lazySingleton
class ResetPasswordUsecase
    extends Usecase<ResetPasswordUsecaseInput, ResetPasswordUsecaseOutput> {
  final AuthRepository _authRepository;

  ResetPasswordUsecase({required AuthRepository authRepository})
      : _authRepository = authRepository;

  @override
  Future<ResetPasswordUsecaseOutput> call(
      ResetPasswordUsecaseInput input) async {
    return await _authRepository.resetPassword(input);
  }

  @override
  Stream<ResetPasswordUsecaseOutput> callStream(
      ResetPasswordUsecaseInput input) {
    throw UnimplementedError();
  }
}
