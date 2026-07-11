import 'package:injectable/injectable.dart';
import 'package:spender/features/add_reminder/domain/model/reminder_model.dart';
import 'package:spender/features/add_reminder/domain/repository/add_reminder_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class AddReminderUsecaseInput extends Input {
  final ReminderModel reminder;
  AddReminderUsecaseInput({
    required this.reminder,
  });
}

class AddReminderUsecaseOutput extends Output {
  AddReminderUsecaseOutput();
}

@lazySingleton
class AddReminderUsecase
    extends Usecase<AddReminderUsecaseInput, AddReminderUsecaseOutput> {
  final AddReminderRepository _addReminderRepository;

  AddReminderUsecase({required AddReminderRepository addReminderRepository})
      : _addReminderRepository = addReminderRepository;

  @override
  Future<AddReminderUsecaseOutput> call(AddReminderUsecaseInput input) async {
    return await _addReminderRepository.addReminder(input);
  }

  @override
  Stream<AddReminderUsecaseOutput> callStream(AddReminderUsecaseInput input) {
    throw UnimplementedError();
  }
}
