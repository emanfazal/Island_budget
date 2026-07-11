import 'package:injectable/injectable.dart';
import 'package:spender/features/add_reminder/domain/model/reminder_model.dart';
import 'package:spender/features/add_reminder/domain/repository/add_reminder_repository.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetRemindersUsecaseInput extends Input {
  final List<QueryFilterModel> filters;
  GetRemindersUsecaseInput({
    required this.filters,
  });
}

class GetRemindersUsecaseOutput extends Output {
  List<ReminderModel> reminders;
  GetRemindersUsecaseOutput({
    required this.reminders,
  });
}

@lazySingleton
class GetRemindersUsecase
    extends Usecase<GetRemindersUsecaseInput, GetRemindersUsecaseOutput> {
  final AddReminderRepository _addReminderRepository;

  GetRemindersUsecase({required AddReminderRepository addReminderRepository})
      : _addReminderRepository = addReminderRepository;

  @override
  Future<GetRemindersUsecaseOutput> call(GetRemindersUsecaseInput input) async {
    return await _addReminderRepository.getReminders(input);
  }

  @override
  Stream<GetRemindersUsecaseOutput> callStream(GetRemindersUsecaseInput input) {
    throw UnimplementedError();
  }
}
