import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/add_budget/presentation/providers/add_budget_provider.dart';
import 'package:spender/features/add_reminder/presentation/providers/add_reminder_provider.dart';
import 'package:spender/features/add_splits/presentation/providers/add_split_provider.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/goals/presentation/providers/goal_provider.dart';
import 'package:spender/features/home/presentation/widgets/due_and_remainder_manger_card.dart';
import 'package:spender/features/home/presentation/widgets/goals_manager_card.dart';
import 'package:spender/features/home/presentation/widgets/home_accounts_manager_card.dart';
import 'package:spender/features/home/presentation/widgets/home_appbar.dart';
import 'package:spender/features/home/presentation/widgets/money_manager_card.dart';
import 'package:spender/features/home/presentation/widgets/split_manager_card.dart';
import 'package:spender/features/home/presentation/widgets/tags_manager_widget.dart';
import 'package:spender/features/profile/presentation/providers/profile_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      if (!mounted) return;

      Provider.of<ProfileProvider>(context, listen: false).getUser(context);
      Provider.of<AddBudgetProvider>(context, listen: false).getBudgets();
      Provider.of<AddBudgetProvider>(context, listen: false)
          .getMonthlyTransactions(DateTime.now());
      Provider.of<AddSplitProvider>(context, listen: false).getSplits();
      Provider.of<AddAccountProvider>(context, listen: false).getAccounts();
      Provider.of<AddReminderProvider>(context, listen: false).getReminders();
      Provider.of<AddTransactionProvider>(context, listen: false)
          .getTransactions();
      Provider.of<GoalProvider>(context, listen: false).getGoals();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      appBar: const HomeAppbar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        child: SingleChildScrollView(
          child: Column(
            spacing: 10.h,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              /// ───────── MONEY MANAGER + OVERLAP ZONE ─────────
               MoneyManagerCard(),
SizedBox(height: 50.h,),


              /// ───────── OTHER HOME SECTIONS ─────────
              const GoalsManagerCard(),
              const HomeAccountsManagerCard(),
              const DueAndRemainderMangerCard(),
              const SplitManagerCard(),
              SizedBox(height: 30.h,),
              // const TagsManagerWidget(),

              120.hb, // bottom padding for FAB / navbar
            ],
          ),
        ),
      ),
    );
  }
}
