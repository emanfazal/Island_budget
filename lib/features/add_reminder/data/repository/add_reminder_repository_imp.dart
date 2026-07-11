import 'package:injectable/injectable.dart';
import 'package:spender/features/add_reminder/domain/data/add_reminder_remote_datasource.dart';
import 'package:spender/features/add_reminder/domain/repository/add_reminder_repository.dart';
import 'package:spender/features/add_reminder/domain/usecases/add_reminder.dart';
import 'package:spender/features/add_reminder/domain/usecases/delete_reminder.dart';
import 'package:spender/features/add_reminder/domain/usecases/get_reminders.dart';
import 'package:spender/features/add_reminder/domain/usecases/update_reminder.dart';

////********** END IMPORTS **********////

@LazySingleton(as: AddReminderRepository)
class AddReminderRepositoryImp implements AddReminderRepository {
////********** START VARIABLES **********////
  final AddReminderRemoteDataSource _addReminderRemoteDataSource;
////********** END VARIABLES **********////

  AddReminderRepositoryImp({
////********** START RECEIVE VALUES **********////
    required AddReminderRemoteDataSource addReminderRemoteDataSource,
////********** END RECEIVE VALUES **********////
  }) :
////********** START SET VALUES **********////
        _addReminderRemoteDataSource = addReminderRemoteDataSource
////********** END SET VALUES **********////
  ;

////********** START METHODS **********////
  /// [AddReminderUsecaseInput] is received to [addReminder] method as parameter
  /// [AddReminderUsecaseOutput] is returned from [addReminder] method
  @override
  Future<AddReminderUsecaseOutput> addReminder(
      AddReminderUsecaseInput input) async {
    return _addReminderRemoteDataSource.addReminder(input);
  }

  /// [GetRemindersUsecaseInput] is received to [getReminders] method as parameter
  /// [GetRemindersUsecaseOutput] is returned from [getReminders] method
  @override
  Future<GetRemindersUsecaseOutput> getReminders(
      GetRemindersUsecaseInput input) async {
    return _addReminderRemoteDataSource.getReminders(input);
  }

  /// [UpdateReminderUsecaseInput] is received to [updateReminder] method as parameter
  /// [UpdateReminderUsecaseOutput] is returned from [updateReminder] method
  @override
  Future<UpdateReminderUsecaseOutput> updateReminder(
      UpdateReminderUsecaseInput input) async {
    return _addReminderRemoteDataSource.updateReminder(input);
  }

  /// [DeleteReminderUsecaseInput] is received to [deleteReminder] method as parameter
  /// [DeleteReminderUsecaseOutput] is returned from [deleteReminder] method
  @override
  Future<DeleteReminderUsecaseOutput> deleteReminder(
      DeleteReminderUsecaseInput input) async {
    return _addReminderRemoteDataSource.deleteReminder(input);
  }

////********** END METHODS **********////
}
