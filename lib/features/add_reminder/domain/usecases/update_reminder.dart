import 'package:injectable/injectable.dart';
import 'package:spender/features/add_reminder/domain/model/reminder_model.dart';
import 'package:spender/features/add_reminder/domain/repository/add_reminder_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class UpdateReminderUsecaseInput extends Input {
  final ReminderModel reminder;
  UpdateReminderUsecaseInput({
    required this.reminder,
  });
}

class UpdateReminderUsecaseOutput extends Output {
  UpdateReminderUsecaseOutput();
}

@lazySingleton
class UpdateReminderUsecase
    extends Usecase<UpdateReminderUsecaseInput, UpdateReminderUsecaseOutput> {
  final AddReminderRepository _addReminderRepository;

  UpdateReminderUsecase({required AddReminderRepository addReminderRepository})
      : _addReminderRepository = addReminderRepository;

  @override
  Future<UpdateReminderUsecaseOutput> call(
      UpdateReminderUsecaseInput input) async {
    return await _addReminderRepository.updateReminder(input);
  }

  @override
  Stream<UpdateReminderUsecaseOutput> callStream(
      UpdateReminderUsecaseInput input) {
    throw UnimplementedError();
  }
}
