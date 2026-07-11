import 'package:injectable/injectable.dart';
import 'package:spender/features/add_reminder/domain/repository/add_reminder_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class DeleteReminderUsecaseInput extends Input {
  final String reminderId;
  DeleteReminderUsecaseInput({
    required this.reminderId,
  });
}

class DeleteReminderUsecaseOutput extends Output {
  DeleteReminderUsecaseOutput();
}

@lazySingleton
class DeleteReminderUsecase
    extends Usecase<DeleteReminderUsecaseInput, DeleteReminderUsecaseOutput> {
  final AddReminderRepository _addReminderRepository;

  DeleteReminderUsecase({required AddReminderRepository addReminderRepository})
      : _addReminderRepository = addReminderRepository;

  @override
  Future<DeleteReminderUsecaseOutput> call(
      DeleteReminderUsecaseInput input) async {
    return await _addReminderRepository.deleteReminder(input);
  }

  @override
  Stream<DeleteReminderUsecaseOutput> callStream(
      DeleteReminderUsecaseInput input) {
    throw UnimplementedError();
  }
}
