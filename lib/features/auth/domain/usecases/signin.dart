import 'package:injectable/injectable.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/features/auth/domain/repository/auth_repository.dart';
import 'package:spender/features/auth/domain/usecases/check_deleted_account.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';

class SigninUsecaseInput extends Input {
  final String email;
  final String password;

  SigninUsecaseInput({
    required this.email,
    required this.password,
  });
}

class SigninUsecaseOutput extends Output {
  final UserModel user;
  final bool isDeleted;

  SigninUsecaseOutput({
    required this.user,
    this.isDeleted = false,
  });
}
@lazySingleton
class SigninUsecase extends Usecase<SigninUsecaseInput, SigninUsecaseOutput> {
  final AuthRepository _authRepository;

  SigninUsecase({required AuthRepository authRepository})
      : _authRepository = authRepository;

  @override
  Future<SigninUsecaseOutput> call(SigninUsecaseInput input) async {
    // 🔍 STEP 1: Check deleted account FIRST
    final deletedCheckOutput = await _authRepository.checkDeletedAccount(
      CheckDeletedAccountInput(email: input.email),
    );

    final user = deletedCheckOutput.user;

    if (user.isDeleted == true) {
      // ⛔ HARD STOP — LOGIN WILL NEVER EXECUTE
      throw MessageException(
        messageEnum: ExceptionMessagesEnum.accountDeleted,
      );
    }

    // ✅ STEP 2: Only login if account is active
    final signinResponse = await _authRepository.signin(input);

    return SigninUsecaseOutput(user: signinResponse.user);
  }

  @override
  Stream<SigninUsecaseOutput> callStream(SigninUsecaseInput input) {
    throw UnimplementedError();
  }
}
