import 'package:flutter/material.dart';
import 'package:spender/features/auth/domain/usecases/reset_password.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class ResetPasswordProvider extends ChangeNotifier {
  Future<void> resetpassword({
    required BuildContext context,
    required String email,
  }) async {
    try {
      final resetPasswordUsecase = sl<ResetPasswordUsecase>();
      final input = ResetPasswordUsecaseInput(email: email);
      await resetPasswordUsecase(input);
    } on MessageException {
      rethrow;
    }
  }
}
