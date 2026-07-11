import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class TransactionSummaryProgressCircle extends StatelessWidget {
  const TransactionSummaryProgressCircle({super.key});

  /// Remaining days in current month
  int _remainingDays() {
    final now = DateTime.now();
    final totalDays = DateTime(now.year, now.month + 1, 0).day;
    return totalDays - now.day + 1;
  }

  bool _isPreviousMonth(String? budgetMonth) {
    if (budgetMonth == null) return false;
    try {
      final parts = budgetMonth.split('-');
      final year = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final now = DateTime.now();

      return (year < now.year) || (year == now.year && month < now.month);
    } catch (_) {
      return false;
    }
  }

  /// Get days in a specific month
  int _getDaysInMonth(int year, int month) {
    return DateTime(year, month + 1, 0).day;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<AddTransactionProvider>(
      builder: (context, provider, child) {
        final monthString = provider.budget?.budgetMonth;
        final isPastMonth = _isPreviousMonth(monthString);
        final budgetAmount = provider.budget?.amount ?? 0;
        final remainingBudget = budgetAmount - provider.expense;

        // Parse month for past month calculations
        int? pastMonthYear;
        int? pastMonth;
        if (isPastMonth && monthString != null) {
          try {
            final parts = monthString.split('-');
            pastMonthYear = int.parse(parts[0]);
            pastMonth = int.parse(parts[1]);
          } catch (_) {
            pastMonthYear = null;
            pastMonth = null;
          }
        }

        // Determine title and values
        String title;
        double displayAmount;
        String subtitle = '';

        if (isPastMonth) {
          // Past Month Cases
          if (remainingBudget < 0) {
            // Past month: Overspent
            title = AppLocalizations.of(context)!.overspent;
            displayAmount = remainingBudget.abs().toDouble();

            if (pastMonthYear != null && pastMonth != null) {
              final daysInMonth = _getDaysInMonth(pastMonthYear, pastMonth);
              final dailyOverspent = displayAmount / daysInMonth;
              subtitle = AppLocalizations.of(context)!.perDay;
              displayAmount = dailyOverspent;
            } else {
              subtitle = AppLocalizations.of(context)!.total;
            }
          } else {
            // Past month: Saved
            title = AppLocalizations.of(context)!.budgetSaved;
            displayAmount = remainingBudget.toDouble();

            if (pastMonthYear != null && pastMonth != null) {
              final daysInMonth = _getDaysInMonth(pastMonthYear, pastMonth);
              final dailySaved = displayAmount / daysInMonth;
              subtitle = AppLocalizations.of(context)!.perDay;
              displayAmount = dailySaved;
            } else {
              subtitle = AppLocalizations.of(context)!.total;
            }
          }
        } else {
          // Current Month Cases
          if (budgetAmount == 0) {
            // No budget set
            title = AppLocalizations.of(context)!.noBudgetsYet;
            displayAmount = provider.expense.toDouble();
            subtitle = AppLocalizations.of(context)!.spent;
          } else {
            final daysRemaining = _remainingDays();

            if (remainingBudget < 0) {
              // Current month: Overspent
              title = AppLocalizations.of(context)!.overspent;
              displayAmount = remainingBudget.abs().toDouble();
              subtitle = AppLocalizations.of(context)!.total;
            } else if (daysRemaining <= 0) {
              // Month ended (edge case)
              title = AppLocalizations.of(context)!.budgetSaved;
              displayAmount = remainingBudget.toDouble();
              subtitle = AppLocalizations.of(context)!.total;
            } else {
              // Current month: Daily limit
              title = AppLocalizations.of(context)!.safeToSpend;
              displayAmount = remainingBudget / daysRemaining;
              subtitle = AppLocalizations.of(context)!.perDay;
            }
          }
        }

        // Determine progress percentage
        double progressPercent;
        if (provider.income == 0 || budgetAmount == 0) {
          progressPercent = 0;
        } else if (provider.expense <= budgetAmount) {
          progressPercent = provider.expense / budgetAmount;
        } else {
          // Overspent - show full circle with overflow
          progressPercent = 1.0;
        }
        progressPercent = progressPercent.clamp(0, 1);

        return ClipRRect(
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(10.r),
          ),
          child: Container(
            width: 130.w,
            height: 1.sh,
            decoration: BoxDecoration(
              color: theme.alternate,
            ),
            child: Stack(
              children: [
                // Glow effect (only show if not overspent)
                if (remainingBudget >= 0 && !isPastMonth && budgetAmount > 0)
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(2.w, 20.h, 0.0, 0.0),
                    child: Container(
                      width: 18.w,
                      height: 1.h,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 25.r,
                            color: theme.primary,
                            offset: Offset(0.0, 1.h),
                            spreadRadius: 20.r,
                          ),
                        ],
                      ),
                    ),
                  ),

                ClipRRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: 30.r,
                      sigmaY: 30.r,
                    ),
                    child: Container(
                      width: 1.sw,
                      height: 1.sh,
                      color: Colors.transparent,
                      child: Stack(
                        alignment: AlignmentDirectional.center,
                        children: [
                          // Circular Progress Indicator
                          CircularPercentIndicator(
                            radius: 53.r,
                            lineWidth: 6.w,
                            percent: progressPercent,
                            animation: true,
                            animateFromLastPercent: true,
                            progressColor: remainingBudget < 0
                                ? theme.error
                                : theme.primary,
                            backgroundColor: theme.secondaryBackground,
                          ),

                          // Text Content
                          Padding(
                            padding: EdgeInsets.only(top: 6.h),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppText(
                                  text: title,
                                  color: remainingBudget < 0
                                      ? theme.error
                                      : theme.secondaryText,
                                  fontSize: 10.sp,
                                ),
                                4.hb,
                                AppText(
                                  text: '\$${displayAmount.toStringAsFixed(2)}',
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                  color: remainingBudget < 0
                                      ? theme.error
                                      : theme.primaryText,
                                ),
                                4.hb,
                                if (subtitle.isNotEmpty)
                                  AppText(
                                    text: subtitle,
                                    color: remainingBudget < 0
                                        ? theme.error.withValues(alpha: 0.8)
                                        : theme.secondaryText,
                                    fontSize: 11.sp,
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
