import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/functions/app_functions.dart';
import 'package:spender/features/add_account/presentation/providers/account_detail_provider.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class CalenderDateSelectProvider extends ChangeNotifier {
  DateTime? selectedDate;
  DateTime selectedMonthYear = DateTime.now();
  Future<void> selectDate(
      {required BuildContext context,
      required int date,
      required String screen}) async {
    selectedDate =
        DateTime(selectedMonthYear.year, selectedMonthYear.month, date);
    notifyListeners();

    if (screen == "accountDetail") {
      final accountDetailProvider =
          Provider.of<AccountDetailProvider>(context, listen: false);
      await accountDetailProvider
          .getAccountTransactions(selectedDate ?? DateTime.now());
    }

    if (screen == "history") {
      if (!context.mounted) return;
      final addTransactionProvider =
          Provider.of<AddTransactionProvider>(context, listen: false);
      addTransactionProvider.filterDailyTransaction(date: selectedDate);
    }
  }

  /// Opens a dialog to select Month & Year
  Future<void> selectMonthYear(
      {required BuildContext context, required String screen}) async {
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
                                  final accountDetailProvider =
                                      Provider.of<AccountDetailProvider>(
                                          context,
                                          listen: false);
                                  final addTransactionProvider =
                                      Provider.of<AddTransactionProvider>(
                                          context,
                                          listen: false);
                                  selectedMonthYear = DateTime(
                                    tempSelectedYear.year,
                                    month,
                                  );
                                  notifyListeners();
                                  selectedDate = DateTime(
                                    tempSelectedYear.year,
                                    month,
                                  );
                                  GoRouter.of(context).pop();
                                  if (screen == "accountDetail") {
                                    await accountDetailProvider
                                        .getAccountTransactions(
                                            selectedDate ?? DateTime.now());
                                  }
                                  if (screen == "history") {
                                    await addTransactionProvider
                                        .getTransactions(date: selectedDate);
                                  }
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
}
