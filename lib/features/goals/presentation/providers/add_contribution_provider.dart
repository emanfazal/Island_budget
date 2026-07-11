import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/goals/domain/model/contribution_model.dart';
import 'package:spender/features/goals/domain/model/goal_model.dart';
import 'package:spender/features/goals/domain/usecases/add_contribution.dart';
import 'package:spender/features/goals/domain/usecases/delete_contribution.dart';
import 'package:spender/features/goals/domain/usecases/get_contributions.dart';
import 'package:spender/features/goals/presentation/providers/goal_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class AddContributionProvider extends ChangeNotifier {
  final TextEditingController amountController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  DateTime? selectedDate;

  /// selection of account
  AccountModel? selectedAccount;

  void selectAccount(AccountModel account) {
    selectedAccount = account;
    notifyListeners();
  }

  Future<void> selectDate(
    BuildContext context,
  ) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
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
      selectedDate = picked;
      dateController.text = DateFormat('yyyy-MM-dd').format(selectedDate!);
      notifyListeners();
    }
  }

  Future<void> addContribution(BuildContext context, GoalModel goal) async {
    try {
      ContributionModel contribution = ContributionModel(
        userId: FirebaseAuth.instance.currentUser?.uid,
        goalId: goal.id,
        accountId: selectedAccount?.id,
        amount: amountController.text.isEmpty
            ? 0.0
            : double.parse(amountController.text),
        note: noteController.text,
        date: selectedDate != null ? Timestamp.fromDate(selectedDate!) : null,
      );
      final addContributionUsecase = sl<AddContributionUsecase>();
      await addContributionUsecase(
          AddContributionUsecaseInput(contribution: contribution));
      await http.post(
        Uri.parse(
            'https://asia-south1-coral-cash-app.cloudfunctions.net/goalConstributeNotification'),
        body: json.encode(
          {
            'goalId': goal.id,
            'userId': goal.userId,
            'type': "contribute",
          },
        ),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      await getContributions(goal.id!);
      if (!context.mounted) return;
      final goalProvider = Provider.of<GoalProvider>(context, listen: false);
      final updatedgoal = goal.copyWith(
        currentAmount: goal.currentAmount! + contribution.amount!,
      );
      await goalProvider.updateGoal(context: context, value: updatedgoal);
      if (!context.mounted) return;

      cleaValues();
    } on MessageException {
      rethrow;
    }
  }

  List<ContributionModel> contributions = [];
  Future<void> getContributions(String goalId) async {
    try {
      contributions.clear();

      final getContributionsUsecase = sl<GetContributionsUsecase>();
      final output =
          await getContributionsUsecase(GetContributionsUsecaseInput(filters: [
        QueryFilterModel(
            field: "userId",
            operator: "isEqualTo",
            value: FirebaseAuth.instance.currentUser?.uid),
        QueryFilterModel(
          field: "goalId",
          operator: "isEqualTo",
          value: goalId,
        ),
      ]));
      contributions = output.contributions;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  Future<void> deleteContribution({
    required BuildContext context,
    required ContributionModel contribution,
  }) async {
    try {
      final deleteContributionUsecase = sl<DeleteContributionUsecase>();
      await deleteContributionUsecase(
          DeleteContributionUsecaseInput(contributionId: contribution.id!));
      await getContributions(contribution.goalId!);
      if (!context.mounted) return;
      final goalProvider = Provider.of<GoalProvider>(context, listen: false);
      GoalModel? reletadGoal = goalProvider.goals.firstWhere(
        (element) => element.id == contribution.goalId,
      );
      final updatedGoal = reletadGoal.copyWith(
          currentAmount: reletadGoal.currentAmount! - contribution.amount!);
      await goalProvider.updateGoal(context: context, value: updatedGoal);
      cleaValues();
    } on MessageException {
      rethrow;
    }
  }

  void cleaValues() {
    amountController.clear();
    noteController.clear();
    dateController.clear();
    selectedDate = null;
    selectedAccount = null;
    notifyListeners();
  }
}
