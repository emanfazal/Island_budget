import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/functions/app_functions.dart';
import 'package:spender/features/add_budget/domain/models/budget_model.dart';
import 'package:spender/features/add_budget/domain/usecases/add_budget.dart';
import 'package:spender/features/add_budget/domain/usecases/get_budgets.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/add_transactions/domain/usecases/get_transaction.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class AddBudgetProvider extends ChangeNotifier {
  final TextEditingController amountController = TextEditingController();
  void updateAmountText(String text) {
    amountController.text = text;
    notifyListeners();
  }

  void calculateAmountText() {
    amountController.text = budgetModel.categoryBudgets
        .map((e) => e.amount)
        .reduce((value, element) => value + element)
        .toString();
    notifyListeners();
  }

  DateTime selectedMonthYear = DateTime.now();

  BudgetModel budgetModel = BudgetModel(categoryBudgets: []);
  void updateBudgetModel(BudgetModel model) {
    budgetModel = model;
    notifyListeners();
  }

  Future<void> addBudget({required BuildContext context}) async {
    try {
      final budget = budgetModel.copyWith(
          amount: double.parse(amountController.text),
          userId: FirebaseAuth.instance.currentUser?.uid,
          budgetMonth: DateFormat("yyyy-MM").format(selectedMonthYear));
      final addBudgetUsecase = sl<AddBudgetUsecase>();
      await addBudgetUsecase(AddBudgetUsecaseInput(budget: budget));

      await getBudgets();
      if (!context.mounted) return;
    } on MessageException {
      rethrow;
    }
  }

  Future<void> selectBudgetMonthYear(BuildContext context) async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    DateTime tempSelectedYear = selectedMonthYear;
    final now = DateTime.now();

    await showDialog<void>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: theme.secondaryBackground,
              title: Text(
                "Select Month & Year",
                style: TextStyle(color: theme.primaryText),
              ),
              content: SizedBox(
                width: 300,
                height: 350,
                child: Column(
                  children: [
                    /// YEAR PICKER (Now rebuilds!)
                    Expanded(
                      child: YearPicker(
                        firstDate: DateTime(now.year - 50),
                        lastDate: DateTime(now.year),
                        selectedDate: tempSelectedYear,
                        onChanged: (year) {
                          setState(() {
                            tempSelectedYear = year; // <-- REBUILD WORKS
                          });
                        },
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// MONTH PICKER
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: List.generate(12, (index) {
                        final month = index + 1;

                        final isFutureMonth =
                            tempSelectedYear.year == now.year &&
                                month > now.month;

                        final isSelected =
                            selectedMonthYear.year == tempSelectedYear.year &&
                                selectedMonthYear.month == month;

                        return GestureDetector(
                          onTap: isFutureMonth
                              ? null
                              : () async {
                                  selectedMonthYear = DateTime(
                                    tempSelectedYear.year,
                                    month,
                                  );
                                  notifyListeners();
                                  GoRouter.of(context).pop();
                                  await getMonthlyTransactions(
                                      selectedMonthYear);
                                  await getBudgets();
                                },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: isSelected
                                  ? theme.primary
                                  : theme.secondaryBackground,
                              border: Border.all(
                                color: isFutureMonth
                                    ? theme.secondaryText.withValues(alpha: 0.3)
                                    : theme.primary.withValues(alpha: 0.6),
                              ),
                            ),
                            child: Text(
                              AppFunctions.monthName(month),
                              style: TextStyle(
                                color: isSelected
                                    ? theme.primaryText
                                    : isFutureMonth
                                        ? theme.secondaryText
                                            .withValues(alpha: 0.3)
                                        : theme.primaryText,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  List<BudgetModel> budgets = [];
  Future<void> getBudgets() async {
    try {
      final getSplitsUsecase = sl<GetBudgetsUsecase>();
      final output = await getSplitsUsecase(
        GetBudgetsUsecaseInput(
          filters: [
            QueryFilterModel(
                field: "userId",
                operator: "isEqualTo",
                value: FirebaseAuth.instance.currentUser?.uid),
            QueryFilterModel(
                field: "budgetMonth",
                operator: "isEqualTo",
                value: DateFormat("yyyy-MM").format(selectedMonthYear)),
          ],
        ),
      );
      budgets = output.budgets;
      budgetModel = budgets.first;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  List<TransactionModel> transactions = [];
  double income = 0;
  double expense = 0;
  Future<void> getMonthlyTransactions(DateTime date) async {
    try {
      final start = DateTime(date.year, date.month);
      final end = DateTime(date.year, date.month + 1);
      final getAccountsUsecase = sl<GetTransactionUsecase>();
      final output =
          await getAccountsUsecase(GetTransactionUsecaseInput(filters: [
        QueryFilterModel(
            field: "userId",
            operator: "isEqualTo",
            value: FirebaseAuth.instance.currentUser?.uid),
        QueryFilterModel(
          field: "date",
          operator: "isGreaterThanOrEqualTo",
          value: Timestamp.fromDate(start),
        ),
        QueryFilterModel(
          field: "date",
          operator: "isLessThan",
          value: Timestamp.fromDate(end),
        ),
      ]));
      transactions = output.transactions;
      income = transactions
          .where((element) =>
              element.transactionType == TransactionTypeEnum.income)
          .fold(0, (previousValue, element) => previousValue + element.amount!);
      expense = transactions
          .where((element) =>
              element.transactionType != TransactionTypeEnum.income)
          .fold(0, (previousValue, element) => previousValue + element.amount!);
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }
}
