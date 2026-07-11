import 'package:injectable/injectable.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/features/auth/domain/repository/auth_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GoogleSigninUsecaseInput extends Input {
  final UserModel user;
  GoogleSigninUsecaseInput({
    required this.user,
  });
}

class GoogleSigninUsecaseOutput extends Output {
  GoogleSigninUsecaseOutput();
}

@lazySingleton
class GoogleSigninUsecase
    extends Usecase<GoogleSigninUsecaseInput, GoogleSigninUsecaseOutput> {
  final AuthRepository _authRepository;

  GoogleSigninUsecase({required AuthRepository authRepository})
      : _authRepository = authRepository;

  @override
  Future<GoogleSigninUsecaseOutput> call(GoogleSigninUsecaseInput input) async {
    return await _authRepository.googleSignin(input);
  }

  @override
  Stream<GoogleSigninUsecaseOutput> callStream(GoogleSigninUsecaseInput input) {
    throw UnimplementedError();
  }
}
