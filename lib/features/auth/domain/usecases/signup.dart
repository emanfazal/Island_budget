import 'package:injectable/injectable.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/features/auth/domain/repository/auth_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class SignupUsecaseInput extends Input {
  final String email;
  final String password;
  final UserModel user;
  SignupUsecaseInput({
    required this.email,
    required this.password,
    required this.user,
  });
}

class SignupUsecaseOutput extends Output {
  SignupUsecaseOutput();
}

@lazySingleton
class SignupUsecase extends Usecase<SignupUsecaseInput, SignupUsecaseOutput> {
  final AuthRepository _authRepository;

  SignupUsecase({required AuthRepository authRepository})
      : _authRepository = authRepository;

  @override
  Future<SignupUsecaseOutput> call(SignupUsecaseInput input) async {
    return await _authRepository.signup(input);
  }

  @override
  Stream<SignupUsecaseOutput> callStream(SignupUsecaseInput input) {
    throw UnimplementedError();
  }
}
