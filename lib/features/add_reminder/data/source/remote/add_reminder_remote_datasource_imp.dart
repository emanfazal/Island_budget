import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:spender/features/add_reminder/domain/data/add_reminder_remote_datasource.dart';
import 'package:spender/features/add_reminder/domain/model/reminder_model.dart';
import 'package:spender/features/add_reminder/domain/usecases/add_reminder.dart';
import 'package:spender/features/add_reminder/domain/usecases/delete_reminder.dart';
import 'package:spender/features/add_reminder/domain/usecases/get_reminders.dart';
import 'package:spender/features/add_reminder/domain/usecases/update_reminder.dart';
import 'package:spender/helpers/network_call_helper/network_call_helper.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/exceptions/message_exception.dart';

////********** END IMPORTS **********////

@LazySingleton(as: AddReminderRemoteDataSource)
class AddReminderRemoteDataSourceImp implements AddReminderRemoteDataSource {
  final Logger _logger;
  final NetworkCallHelper _networkCallHelper;

  AddReminderRemoteDataSourceImp({
    required Logger logger,
    required NetworkCallHelper networkCallHelper,
  })  : _logger = logger,
        _networkCallHelper = networkCallHelper;
  final firestore = FirebaseFirestore.instance;

////********** START METHODS **********////
  @override
  Future<AddReminderUsecaseOutput> addReminder(
      AddReminderUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "reminders",
        docIds: [],
        data: input.reminder.toJson(),
      );

      _logger.i("Added transaction response id: $response");
      return AddReminderUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [GetRemindersUsecaseInput] is received to [getReminders] method as parameter
  /// [GetRemindersUsecaseOutput] is returned from [getReminders] method
  @override
  Future<GetRemindersUsecaseOutput> getReminders(
      GetRemindersUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.queryDocuments(
        collectionPath: firestore.collection("reminders"),
        filters: input.filters,
      );
      final docs = response.docs.map((e) => e.data()).toList();
      final reminders =
          docs.map((branch) => ReminderModel.fromJson(branch)).toList();
      _logger.i("Get reminders response: $reminders");
      return GetRemindersUsecaseOutput(reminders: reminders);
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [UpdateReminderUsecaseInput] is received to [updateReminder] method as parameter
  /// [UpdateReminderUsecaseOutput] is returned from [updateReminder] method
  @override
  Future<UpdateReminderUsecaseOutput> updateReminder(
      UpdateReminderUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "reminders",
        docIds: [input.reminder.id!],
        data: input.reminder.toJson(),
        merge: true,
      );

      _logger.i("updte transaction response id: $response");
      return UpdateReminderUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [DeleteReminderUsecaseInput] is received to [deleteReminder] method as parameter
  /// [DeleteReminderUsecaseOutput] is returned from [deleteReminder] method
  @override
  Future<DeleteReminderUsecaseOutput> deleteReminder(
      DeleteReminderUsecaseInput input) async {
    try {
      await _networkCallHelper.deleteDocument(
        collectionPath: "reminders",
        docIds: [input.reminderId],
      );
      return DeleteReminderUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

////********** END METHODS **********////
}
