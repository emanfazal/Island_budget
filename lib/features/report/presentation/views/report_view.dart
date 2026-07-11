import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/features/goals/presentation/providers/goal_provider.dart';
import 'package:spender/features/report/presentation/providers/report_provider.dart';
import 'package:spender/features/report/presentation/widgets/goal_donut_chart.dart';
import 'package:spender/features/report/presentation/widgets/income_expense_bar.dart';
import 'package:spender/features/report/presentation/widgets/income_expense_manager_card.dart';
import 'package:spender/features/report/presentation/widgets/report_app_bar.dart';
import 'package:spender/features/report/presentation/widgets/report_recent_transactions.dart';
import 'package:spender/features/report/presentation/widgets/report_spend_progress_card.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class ReportView extends StatefulWidget {
  const ReportView({super.key});

  @override
  State<ReportView> createState() => _ReportViewState();
}

class _ReportViewState extends State<ReportView> {
  @override
  void initState() {
    super.initState();
    final provider = Provider.of<ReportProvider>(context, listen: false);
    Future.delayed(
        const Duration(milliseconds: 100), () => provider.getTransactions());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Scaffold(
        appBar: ReportAppBar(),
        backgroundColor: theme.primaryBackground,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          child: SingleChildScrollView(
            child: Column(spacing: 10.h, children: [
              ReportSpendProgressCard(),
              ReportRecentTransactions(),
              Consumer<ReportProvider>(
                builder: (context, reportProvider, child) => Column(
                  spacing: 10.h,
                  children: [
                    IncomeExpenseBar(
                      transactions: reportProvider.transactions,
                    ),
                    // Income Manager Card
                    IncomeExpenseManagerCard(
                      transactions: reportProvider.transactions,
                      type: 'income',
                    ),
                    // Expense Manager Card
                    IncomeExpenseManagerCard(
                      transactions: reportProvider.transactions,
                      type: 'expense',
                    ),
                    Consumer<GoalProvider>(
                      builder: (context, goalProvider, child) =>
                          GoalsManagerCard(
                        goals: goalProvider.goals,
                      ),
                    ),
                  ],
                ),
              ),
              120.hb,
            ]),
          ),
        ));
  }
}
