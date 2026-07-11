import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_glowing_container.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/report/presentation/providers/report_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:tabler_icons/tabler_icons.dart';

class ReportSpendProgressCard extends StatefulWidget {
  const ReportSpendProgressCard({super.key});

  @override
  State<ReportSpendProgressCard> createState() =>
      _ReportSpendProgressCardState();
}

class _ReportSpendProgressCardState extends State<ReportSpendProgressCard> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final reportProvider = Provider.of<ReportProvider>(context);

    // Get data from provider
    final expense = reportProvider.expense;
    final budget = reportProvider.budget;
    final budgetAmount = budget?.amount ?? 0;

    // Calculate budget usage percentage
    final budgetUsagePercent =
        budgetAmount > 0 ? (expense / budgetAmount).clamp(0, 1).toDouble() : 0;

    // Calculate remaining budget
    final remainingBudget = budgetAmount - expense;

    // Calculate days in month and remaining days
    final currentDate = reportProvider.selectedMonthYear;
    final daysInMonth =
        DateTime(currentDate.year, currentDate.month + 1, 0).day;
    final daysRemaining = daysInMonth - currentDate.day + 1;

    // Calculate safe daily spend (remaining budget divided by remaining days)
    final safeDailySpend =
        daysRemaining > 0 ? remainingBudget / daysRemaining : remainingBudget;

    // Format month name
    final monthName = _getMonthName(currentDate.month);

    return AppGlowingContainer(
      glowColor: theme.primary,
      backgroundColor: theme.secondaryBackground,
      borderColor: theme.alternate,
      glowBottomRight: true,
      glowTopLeft: true,
      child: Padding(
        padding: EdgeInsets.all(14.w), // Reduced from 16.w
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header section - more compact
            InkWell(
              onTap: () => reportProvider.selectBudgetMonthYear(context),
              borderRadius: BorderRadius.circular(8.r),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        TablerIcons.chart_bar,
                        color: theme.secondaryText,
                        size: 16.sp, // Reduced from 18.sp
                      ),
                      SizedBox(width: 8.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: AppLocalizations.of(context)!.budgetUsage,
                            color: theme.primaryText,
                            fontSize: 14.sp, // Reduced from 16.sp
                            fontWeight: FontWeight.w600,
                          ),
                          AppText(
                            text: '$monthName ${currentDate.year}',
                            color: theme.secondaryText,
                            fontSize: 11.sp, // Reduced from 12.sp
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.all(5.r), // Reduced from 6.r
                    decoration: BoxDecoration(
                      color: theme.seconderyLite,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Icon(
                      TablerIcons.chevron_right,
                      color: theme.primary,
                      size: 16.sp, // Reduced from 18.sp
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 14.h), // Reduced from 20.h

            // Main progress ring section - much smaller
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer progress ring - Budget usage
                  CircularPercentIndicator(
                    radius: 50.r, // Reduced from 65.r
                    lineWidth: 8.w, // Reduced from 10.w
                    percent: budgetUsagePercent.toDouble(),
                    animation: true,
                    animateFromLastPercent: true,
                    progressColor: _getProgressColor(budgetUsagePercent, theme),
                    backgroundColor: theme.seconderyLite.withValues(alpha: 0.3),
                    circularStrokeCap: CircularStrokeCap.round,
                  ),

                  // Inner content
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText(
                        text:
                            '${(budgetUsagePercent * 100).toStringAsFixed(0)}%',
                        fontSize: 18.sp, // Reduced from 22.sp
                        fontWeight: FontWeight.w700,
                        color: _getProgressColor(budgetUsagePercent, theme),
                      ),
                      AppText(
                        text: AppLocalizations.of(context)!.used,
                        fontSize: 9.sp, // Reduced from 10.sp
                        color: theme.secondaryText,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 12.h), // Reduced from 16.h

            // Budget details section - horizontal layout for compactness
            Container(
              padding: EdgeInsets.symmetric(
                   vertical: 10.h), // More compact padding
              decoration: BoxDecoration(
                color: theme.seconderyLite,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: theme.alternate.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _buildCompactBudgetItem(
                          icon: TablerIcons.wallet,
                          label: AppLocalizations.of(context)!.total,
                          value: budgetAmount,
                          color: theme.primary,
                          theme: theme,
                        ),
                      ),
                      Expanded(
                        child: _buildCompactBudgetItem(
                          icon: TablerIcons.wallet,
                          label: AppLocalizations.of(context)!.remaining,
                          value: remainingBudget.toDouble(),
                          color:
                              remainingBudget >= 0 ? Colors.green : theme.error,
                          theme: theme,
                        ),
                      ),
                      Expanded(
                        child: _buildCompactBudgetItem(
                          icon: TablerIcons.calendar_stats,
                          label: AppLocalizations.of(context)!.safeDailySpend,
                          value: safeDailySpend,
                          color: Colors.green,
                          theme: theme,
                          center: true,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactBudgetItem({
    required IconData icon,
    required String label,
    required num value,
    required Color color,
    required ThemeColors theme,
    bool center = false,
  }) {
    return Row(
      mainAxisAlignment:
          center ? MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        Container(
          width: 20.r, // Reduced from 32.r
          height: 20.r,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(7.r),
          ),
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: 13.sp, // Reduced from 14.sp
            color: color,
          ),
        ),
        SizedBox(width: 3.w), // Reduced from 12.w
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText(
              text: label,
              fontSize: 9.sp, // Reduced from 11.sp
              color: theme.secondaryText,
            ),
            AppText(
              text: '\$${value.toStringAsFixed(2)}',
              fontSize: 13.sp, // Reduced from 14.sp
              fontWeight: FontWeight.w600,
              color: theme.primaryText,
            ),
          ],
        ),
      ],
    );
  }

  Color _getProgressColor(num percentage, ThemeColors theme) {
    if (percentage < 0.5) return Colors.green;
    if (percentage < 0.8) return Colors.orange;
    return theme.error;
  }

  // Get month name from month number
  String _getMonthName(int month) {
    switch (month) {
      case 1:
        return AppLocalizations.of(context)!.january;
      case 2:
        return AppLocalizations.of(context)!.february;
      case 3:
        return AppLocalizations.of(context)!.march;
      case 4:
        return AppLocalizations.of(context)!.april;
      case 5:
        return AppLocalizations.of(context)!.may;
      case 6:
        return AppLocalizations.of(context)!.june;
      case 7:
        return AppLocalizations.of(context)!.july;
      case 8:
        return AppLocalizations.of(context)!.august;
      case 9:
        return AppLocalizations.of(context)!.september;
      case 10:
        return AppLocalizations.of(context)!.october;
      case 11:
        return AppLocalizations.of(context)!.november;
      case 12:
        return AppLocalizations.of(context)!.december;
      default:
        return '';
    }
  }
}
