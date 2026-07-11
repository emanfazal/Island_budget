import 'package:injectable/injectable.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/features/auth/domain/repository/auth_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class AppleSigninUsecaseInput extends Input {
  final UserModel user;
  AppleSigninUsecaseInput({
    required this.user,
  });
}

class AppleSigninUsecaseOutput extends Output {
  AppleSigninUsecaseOutput();
}

@lazySingleton
class AppleSigninUsecase
    extends Usecase<AppleSigninUsecaseInput, AppleSigninUsecaseOutput> {
  final AuthRepository _authRepository;

  AppleSigninUsecase({required AuthRepository authRepository})
      : _authRepository = authRepository;

  @override
  Future<AppleSigninUsecaseOutput> call(AppleSigninUsecaseInput input) async {
    return await _authRepository.appleSignin(input);
  }

  @override
  Stream<AppleSigninUsecaseOutput> callStream(AppleSigninUsecaseInput input) {
    throw UnimplementedError();
  }
}
