import 'package:injectable/injectable.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/features/auth/domain/repository/auth_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class CheckDeletedAccountInput extends Input {
  final String email;
  CheckDeletedAccountInput({required this.email});
}
class CheckDeletedAccountOutput extends Output {
  final UserModel user; // ✅ non-null
  CheckDeletedAccountOutput({required this.user});
}

@lazySingleton
class CheckDeletedAccountUsecase
    extends Usecase<CheckDeletedAccountInput, CheckDeletedAccountOutput> {
  final AuthRepository _authRepository;

  CheckDeletedAccountUsecase({required AuthRepository authRepository})
      : _authRepository = authRepository;

  @override
  Future<CheckDeletedAccountOutput> call(CheckDeletedAccountInput input) async {
    final output = await _authRepository.checkDeletedAccount(input);

    if (output.user == null) {
      // User document not found
      throw MessageException(messageEnum: ExceptionMessagesEnum.userNotFound);
    }

    // ✅ Always return a non-null user
    return CheckDeletedAccountOutput(user: output.user!);
  }

  @override
  Stream<CheckDeletedAccountOutput> callStream(CheckDeletedAccountInput input) {
    throw UnimplementedError();
  }
}
