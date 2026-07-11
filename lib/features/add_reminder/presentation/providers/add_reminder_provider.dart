import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:spender/features/add_reminder/domain/model/reminder_model.dart';
import 'package:spender/features/add_reminder/domain/usecases/add_reminder.dart';
import 'package:spender/features/add_reminder/domain/usecases/delete_reminder.dart';
import 'package:spender/features/add_reminder/domain/usecases/get_reminders.dart';
import 'package:spender/features/add_reminder/domain/usecases/update_reminder.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class AddReminderProvider extends ChangeNotifier {
  void setValues(ReminderModel reminder) {
    seletcedTrabsactionType = reminder.transactionType!;
    amount = reminder.amount!;
    selectedCategory = reminder.category;
    nameOfReminder = reminder.nameOfReminder;
    selectedDate = reminder.date!.toDate();
    notifyListeners();
  }

  TransactionTypeEnum seletcedTrabsactionType = TransactionTypeEnum.income;

  void setTransactionType(TransactionTypeEnum type) {
    seletcedTrabsactionType = type;
    notifyListeners();
  }

  bool isSelectedType(TransactionTypeEnum type) {
    return seletcedTrabsactionType == type;
  }

  double amount = 0.0;

  void setAmount(double amount) {
    this.amount = amount;
    notifyListeners();
  }

  /// selection of category name
  CategoryEnum? selectedCategory;

  void selectCategory(CategoryEnum value) {
    selectedCategory = value;
    notifyListeners();
  }

  /// selection of note
  String? nameOfReminder;

  void setNameOfReminder(String value) {
    nameOfReminder = value;
    notifyListeners();
  }

  /// selection of date
  DateTime? selectedDate;

  void selectDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  Future<void> addReminder(BuildContext context) async {
    try {
      ReminderModel reminder = ReminderModel(
        userId: FirebaseAuth.instance.currentUser?.uid,
        transactionType: seletcedTrabsactionType,
        amount: amount,
        category: selectedCategory,
        nameOfReminder: nameOfReminder,
        date: selectedDate != null ? Timestamp.fromDate(selectedDate!) : null,
        createdAt: Timestamp.now(),
      );
      final addReminderUsecase = sl<AddReminderUsecase>();
      await addReminderUsecase(AddReminderUsecaseInput(reminder: reminder));

      await getReminders();
      if (!context.mounted) return;

      clearValues();
    } on MessageException {
      rethrow;
    }
  }

  /// delete reminder
  Future<void> deleteReminder({required String reminderId}) async {
    try {
      final deleteReminderUsecase = sl<DeleteReminderUsecase>();
      await deleteReminderUsecase(
          DeleteReminderUsecaseInput(reminderId: reminderId));
      await getReminders();
    } on MessageException {
      rethrow;
    }
  }

  /// get accounts
  List<ReminderModel> reminders = [];
  double totalDue = 0.0;
  Future<void> getReminders() async {
    try {
      final getAccountsUsecase = sl<GetRemindersUsecase>();
      final output =
          await getAccountsUsecase(GetRemindersUsecaseInput(filters: [
        QueryFilterModel(
            field: "userId",
            operator: "isEqualTo",
            value: FirebaseAuth.instance.currentUser?.uid)
      ]));
      reminders = output.reminders;
      totalDue = reminders.fold(
          0, (previousValue, element) => previousValue + element.amount!);
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  /// update reminder
  Future<void> updateReminder(
      {required BuildContext context, required ReminderModel value}) async {
    try {
      final updateReminderUsecase = sl<UpdateReminderUsecase>();
      await updateReminderUsecase(UpdateReminderUsecaseInput(reminder: value));
      await getReminders();
      if (!context.mounted) return;
      clearValues();
    } on MessageException {
      rethrow;
    }
  }

  void clearValues() {
    seletcedTrabsactionType = TransactionTypeEnum.income;
    amount = 0.0;
    selectedCategory = null;
    nameOfReminder = null;
    selectedDate = null;
    notifyListeners();
  }
}
