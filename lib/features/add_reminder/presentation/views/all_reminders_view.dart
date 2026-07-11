import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/functions/app_functions.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_reminder/presentation/providers/add_reminder_provider.dart';
import 'package:spender/features/home/presentation/widgets/reminder_card_widget.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class AllRemindersView extends StatelessWidget {
  const AllRemindersView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final reminderProvider = Provider.of<AddReminderProvider>(context);
    final reminders = reminderProvider.reminders;

    // 🔹 Calculate total sum of reminders
    final double totalAmount = reminders.fold(
      0.0,
      (sum, reminder) => sum + (reminder.amount ?? 0),
    );

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: theme.primaryBackground,
        title: AppText(
          text: AppLocalizations.of(context)!.allReminders,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            size: 24.sp,
            color: theme.primaryText,
          ),
          onPressed: () => GoRouter.of(context).pop(),
        ),
        centerTitle: true,
      ),
      body: reminders.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.account_balance_wallet,
                    size: 60.sp,
                    color: theme.secondaryText,
                  ),
                  SizedBox(height: 16.h),
                  AppText(
                    text: AppLocalizations.of(context)!.noAccountsFound,
                    fontSize: 16.sp,
                    color: theme.secondaryText,
                  ),
                ],
              ),
            )
          : Column(
              children: [
                // 🔹 Total Sum Section
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.all(16.w),
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: theme.secondaryBackground,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: AppLocalizations.of(context)!.totalAmount,
                        fontSize: 14.sp,
                        color: theme.secondaryText,
                      ),
                      SizedBox(height: 6.h),
                      AppText(
                        text: '\$${AppFunctions.formatNumber(totalAmount)}',
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.primaryText,
                      ),
                    ],
                  ),
                ),

                // 🔹 Reminders List
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    itemCount: reminders.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: ReminderCardWidget(
                          reminder: reminders[index],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
