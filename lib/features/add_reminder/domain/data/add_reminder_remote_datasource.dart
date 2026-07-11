import 'package:spender/features/add_reminder/domain/usecases/add_reminder.dart';
import 'package:spender/features/add_reminder/domain/usecases/delete_reminder.dart';
import 'package:spender/features/add_reminder/domain/usecases/get_reminders.dart';
import 'package:spender/features/add_reminder/domain/usecases/update_reminder.dart';
import 'package:spender/infrastructure/datasource.dart';

////********** END IMPORTS **********////

abstract class AddReminderRemoteDataSource extends DataSource {
  ////********** START METHODS **********////
  /// [AddReminderUsecaseInput] is received to [addReminder] method as parameter
  /// [AddReminderUsecaseOutput] is returned from [addReminder] method
  Future<AddReminderUsecaseOutput> addReminder(AddReminderUsecaseInput input);

  /// [GetRemindersUsecaseInput] is received to [getReminders] method as parameter
  /// [GetRemindersUsecaseOutput] is returned from [getReminders] method
  Future<GetRemindersUsecaseOutput> getReminders(
      GetRemindersUsecaseInput input);

  /// [UpdateReminderUsecaseInput] is received to [updateReminder] method as parameter
  /// [UpdateReminderUsecaseOutput] is returned from [updateReminder] method
  Future<UpdateReminderUsecaseOutput> updateReminder(
      UpdateReminderUsecaseInput input);

  /// [DeleteReminderUsecaseInput] is received to [deleteReminder] method as parameter
  /// [DeleteReminderUsecaseOutput] is returned from [deleteReminder] method
  Future<DeleteReminderUsecaseOutput> deleteReminder(
      DeleteReminderUsecaseInput input);

////********** END METHODS **********////
}
