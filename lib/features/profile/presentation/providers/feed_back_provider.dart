import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:spender/features/profile/domain/usecases/send_feedback.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class FeedBackProvider extends ChangeNotifier {
  Future<void> sendFeedback(String message) async {
    try {
      final sendFeedbackusecase = sl<SendFeedbackUsecase>();
      final input = SendFeedbackUsecaseInput(
          message: message, userId: FirebaseAuth.instance.currentUser!.uid);
      await sendFeedbackusecase(input);
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }
}
