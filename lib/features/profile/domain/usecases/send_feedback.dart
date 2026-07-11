import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class SendFeedbackUsecaseInput extends Input {
  final String message;
  final String userId;
  SendFeedbackUsecaseInput({
    required this.message,
    required this.userId,
  });
}

class SendFeedbackUsecaseOutput extends Output {
  SendFeedbackUsecaseOutput();
}

@lazySingleton
class SendFeedbackUsecase
    extends Usecase<SendFeedbackUsecaseInput, SendFeedbackUsecaseOutput> {
  final ProfileRepository _profileRepository;

  SendFeedbackUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<SendFeedbackUsecaseOutput> call(SendFeedbackUsecaseInput input) async {
    return await _profileRepository.sendFeedback(input);
  }

  @override
  Stream<SendFeedbackUsecaseOutput> callStream(SendFeedbackUsecaseInput input) {
    throw UnimplementedError();
  }
}
