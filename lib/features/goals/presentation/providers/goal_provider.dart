import 'dart:convert';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/goals/domain/model/goal_model.dart';
import 'package:spender/features/goals/domain/usecases/add_goal.dart';
import 'package:spender/features/goals/domain/usecases/delete_goal.dart';
import 'package:spender/features/goals/domain/usecases/get_goals.dart';
import 'package:spender/features/goals/domain/usecases/update_goal.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class GoalProvider extends ChangeNotifier {
  /// Controllers
  final TextEditingController goalNameController = TextEditingController();
  final TextEditingController targetAmountController = TextEditingController();
  final TextEditingController currentAmountController = TextEditingController();
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController targetDateController = TextEditingController();
  GoalTypeEnum seletcedGoalType = GoalTypeEnum.general;

  void setGoalType(GoalTypeEnum type) {
    seletcedGoalType = type;
    notifyListeners();
  }

  bool isSelectedType(GoalTypeEnum type) {
    return seletcedGoalType == type;
  }

  /// State
  String icon = '🎯';
  Color color = Colors.blue;

  DateTime startDate = DateTime.now();
  DateTime? targetDate;

  List<GoalModel> goals = [];

  /// Set values for editing
  void setValues(GoalModel goal) {
    goalNameController.text = goal.name ?? '';
    targetAmountController.text = goal.targetAmount?.toString() ?? '';
    currentAmountController.text = goal.currentAmount?.toString() ?? '';
    seletcedGoalType = goal.type ?? GoalTypeEnum.general;
    icon = goal.icon ?? '🎯';
    color = goal.color ?? Colors.blue;
    startDate = goal.startDate?.toDate() ?? DateTime.now();
    targetDate = goal.targetDate?.toDate();
    startDateController.text = DateFormat('yyyy-MM-dd').format(startDate);
    targetDateController.text =
        targetDate != null ? DateFormat('yyyy-MM-dd').format(targetDate!) : '';
    notifyListeners();
  }

  /// Date picker
  Future<void> selectDate(BuildContext context,
      {required bool isStartDate}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStartDate ? startDate : (targetDate ?? DateTime.now()),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Provider.of<ThemeProvider>(context, listen: false)
                  .colors
                  .primary,
              onPrimary: Provider.of<ThemeProvider>(context, listen: false)
                  .colors
                  .primaryText,
              surface: Provider.of<ThemeProvider>(context, listen: false)
                  .colors
                  .secondaryBackground,
              onSurface: Provider.of<ThemeProvider>(context, listen: false)
                  .colors
                  .primaryText,
            ),
            dialogTheme: DialogThemeData(
              backgroundColor:
                  Provider.of<ThemeProvider>(context, listen: false)
                      .colors
                      .secondaryBackground,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      if (isStartDate) {
        startDate = picked;
        startDateController.text = DateFormat('yyyy-MM-dd').format(startDate);
      } else {
        targetDate = picked;
        targetDateController.text =
            DateFormat('yyyy-MM-dd').format(targetDate!);
      }
      notifyListeners();
    }
  }

  void setIcon(String value) {
    icon = value;
    notifyListeners();
  }

  void toggleColor() {
    color = color == Colors.blue ? Colors.green : Colors.blue;
    notifyListeners();
  }

  /// Add Goal
  Future<void> addGoal(BuildContext context) async {
    try {
      final goal = GoalModel(
        userId: FirebaseAuth.instance.currentUser?.uid,
        name: goalNameController.text,
        targetAmount: double.tryParse(targetAmountController.text),
        currentAmount: double.tryParse(currentAmountController.text),
        initialAmount: double.tryParse(currentAmountController.text),
        startDate: Timestamp.fromDate(startDate),
        targetDate: targetDate != null ? Timestamp.fromDate(targetDate!) : null,
        type: seletcedGoalType,
        icon: icon,
        color: color,
      );

      final addGoalUsecase = sl<AddGoalUsecase>();
      final output = await addGoalUsecase(AddGoalUsecaseInput(goal: goal));
      log(output.goalId);
      await http.post(
        Uri.parse(
            'https://asia-south1-coral-cash-app.cloudfunctions.net/goalConstributeNotification'),
        body: json.encode(
          {
            'goalId': output.goalId,
            'userId': goal.userId,
            'type': "create",
          },
        ),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      await getGoals();
      if (!context.mounted) return;

      clearValues();
    } on MessageException {
      rethrow;
    } catch (e) {
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// Update Goal
  Future<void> updateGoal(
      {required BuildContext context, required GoalModel value}) async {
    try {
      final goal = GoalModel(
        id: value.id,
        userId: FirebaseAuth.instance.currentUser?.uid,
        name: goalNameController.text,
        targetAmount: double.tryParse(targetAmountController.text),
        currentAmount: double.tryParse(currentAmountController.text),
        initialAmount: value.initialAmount,
        startDate: Timestamp.fromDate(startDate),
        targetDate: targetDate != null ? Timestamp.fromDate(targetDate!) : null,
        type: seletcedGoalType,
        icon: icon,
        color: color,
      );

      final updateGoalUsecase = sl<UpdateGoalUsecase>();
      await updateGoalUsecase(UpdateGoalUsecaseInput(goal: goal));

      await getGoals();
      if (!context.mounted) return;

      clearValues();
    } on MessageException {
      rethrow;
    }
  }

  /// Delete Goal
  Future<void> deleteGoal({required String goalId}) async {
    try {
      final deleteGoalUsecase = sl<DeleteGoalUsecase>();
      await deleteGoalUsecase(DeleteGoalUsecaseInput(goalId: goalId));

      await getGoals();
    } on MessageException {
      rethrow;
    }
  }

  /// Get Goals
  Future<void> getGoals() async {
    try {
      final getGoalsUsecase = sl<GetGoalsUsecase>();
      final output = await getGoalsUsecase(GetGoalsUsecaseInput(filters: [
        QueryFilterModel(
          field: "userId",
          operator: "isEqualTo",
          value: FirebaseAuth.instance.currentUser?.uid,
        ),
      ]));

      goals = output.goals;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  /// Clear form
  void clearValues() {
    goalNameController.clear();
    targetAmountController.clear();
    currentAmountController.clear();
    startDateController.text = DateFormat('yyyy-MM-dd').format(DateTime.now());
    targetDateController.clear();
    seletcedGoalType = GoalTypeEnum.general;
    icon = '🎯';
    color = Colors.blue;
    startDate = DateTime.now();
    targetDate = null;
    notifyListeners();
  }

  @override
  void dispose() {
    goalNameController.dispose();
    targetAmountController.dispose();
    currentAmountController.dispose();
    startDateController.dispose();
    targetDateController.dispose();
    super.dispose();
  }
}
