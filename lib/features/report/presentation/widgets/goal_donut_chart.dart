import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_glowing_container.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/goals/domain/model/goal_model.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';

class GoalsManagerCard extends StatelessWidget {
  final List<GoalModel> goals;

  const GoalsManagerCard({
    required this.goals,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    // Calculate total target and saved amounts
    final totalTargetAmount =
        goals.fold<double>(0, (sum, goal) => sum + (goal.targetAmount ?? 0));
    final totalSavedAmount =
        goals.fold<double>(0, (sum, goal) => sum + (goal.currentAmount ?? 0));

    // Calculate overall progress percentage
    final overallProgress = totalTargetAmount > 0
        ? (totalSavedAmount / totalTargetAmount * 100)
        : 0;

    // Sort goals by progress (highest first)
    goals.sort((a, b) {
      final progressA = (a.targetAmount ?? 0) > 0
          ? ((a.currentAmount ?? 0) / (a.targetAmount ?? 1) * 100)
          : 0;
      final progressB = (b.targetAmount ?? 0) > 0
          ? ((b.currentAmount ?? 0) / (b.targetAmount ?? 1) * 100)
          : 0;
      return progressB.compareTo(progressA);
    });

    // Take only top 5 goals to display
    final topGoals = goals.take(5).toList();

    return AppGlowingContainer(
      width: 1.sw,
      glowColor: theme.primary, // Using success color for goals
      borderColor: theme.alternate,
      backgroundColor: theme.secondaryBackground,
      glowTopRight: true,
      glowBottomRight: true,
      child: Container(
        width: 1.sw,
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: "Goals Report",
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          AppText(
                            text: "Total Saved",
                            color: theme.secondaryText,
                            fontSize: 11.sp,
                          ),
                          4.hb,
                          AppText(
                            text: '\$${totalSavedAmount.toStringAsFixed(0)}',
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500,
                            color: theme.success,
                          ),
                        ],
                      ),
                    ],
                  ),
                  10.hb,

                  // SINGLE DONUT CHART - Saved vs Remaining
                  if (goals.isNotEmpty && totalTargetAmount > 0)
                    Stack(
                      alignment: AlignmentDirectional.center,
                      children: [
                        // Pie Chart - SINGLE DONUT showing saved vs remaining
                        SizedBox(
                          width: 370.w,
                          height: 160.h,
                          child: PieChart(
                            PieChartData(
                              sections: _createSingleDonutChartData(
                                savedPercentage: overallProgress.toDouble(),
                                savedColor: theme.success,
                                remainingColor:
                                    theme.secondaryText.withValues(alpha: 0.2),
                              ),
                              centerSpaceRadius: 52.r, // Creates the donut hole
                              sectionsSpace: 0, // No space between sections
                              startDegreeOffset: -90,
                            ),
                          ),
                        ),
                        // Center circle border - ENHANCES THE DONUT/CURVE EFFECT
                        Container(
                          width: 123.r,
                          height: 123.r,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: theme.secondaryText.withValues(alpha: 0.1),
                              width: 10.w,
                            ),
                          ),
                        ),
                        // Center text showing % and amounts
                        Container(
                          width: 123.r,
                          height: 123.r,
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppText(
                                text: '${overallProgress.toStringAsFixed(0)}%',
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w600,
                                color: theme.success,
                              ),
                              4.hb,
                              AppText(
                                text:
                                    '\$${totalSavedAmount.toStringAsFixed(0)}',
                                fontSize: 12.sp,
                                color: theme.success,
                              ),
                              2.hb,
                              AppText(
                                text:
                                    'of \$${totalTargetAmount.toStringAsFixed(0)}',
                                fontSize: 9.sp,
                                color: theme.secondaryText,
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  else
                    Container(
                      width: 370.w,
                      height: 160.h,
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppText(
                            text: '🎯',
                            fontSize: 40.sp,
                          ),
                          8.hb,
                          AppText(
                            text: "No goals set",
                            color: theme.secondaryText,
                            fontSize: 14.sp,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            10.hb,

            // Goals list with LINEAR PROGRESS BARS
            if (goals.isNotEmpty)
              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.only(bottom: 10.h, left: 12.w, right: 12.w),
                children: topGoals.map((goal) {
                  final targetAmount = goal.targetAmount ?? 0;
                  final savedAmount = goal.currentAmount ?? 0;
                  final progress =
                      targetAmount > 0 ? (savedAmount / targetAmount * 100) : 0;
                  final goalColor = goal.color ?? theme.primary;

                  return Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: _GoalCard(
                      goal: goal,
                      progress: progress.toDouble(),
                      goalColor: goalColor,
                      theme: theme,
                    ),
                  );
                }).toList(),
              )
            else
              Padding(
                padding: EdgeInsets.only(bottom: 20.h),
                child: AppText(
                  text: "Add your first goal to get started",
                  color: theme.secondaryText,
                  fontSize: 14.sp,
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Create single donut chart data showing saved vs remaining
  List<PieChartSectionData> _createSingleDonutChartData({
    required double savedPercentage,
    required Color savedColor,
    required Color remainingColor,
  }) {
    return [
      // Saved section - FILLED ARC (Green)
      PieChartSectionData(
        color: savedColor,
        value: savedPercentage,
        radius: 28.r,
        borderSide: BorderSide(
          color: Colors.white,
          width: 1.w,
        ),
        showTitle: false,
      ),
      // Remaining section - EMPTY ARC (Grey)
      PieChartSectionData(
        color: remainingColor,
        value: 100 - savedPercentage,
        radius: 28.r,
        showTitle: false,
      ),
    ];
  }
}

class _GoalCard extends StatelessWidget {
  final GoalModel goal;
  final double progress;
  final Color goalColor;
  final ThemeColors theme;

  const _GoalCard({
    required this.goal,
    required this.progress,
    required this.goalColor,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final name = goal.name ?? '';
    final targetAmount = goal.targetAmount ?? 0;
    final savedAmount = goal.currentAmount ?? 0;
    final targetDate = goal.targetDate?.toDate();
    final icon = goal.icon ?? '🎯';
    final remainingAmount = targetAmount - savedAmount;

    // Format target date
    final dateString = targetDate != null
        ? DateFormat('MMM dd, yyyy').format(targetDate)
        : 'No target date';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Goal name and progress percentage
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                // Icon container
                Container(
                  width: 28.r,
                  height: 28.r,
                  decoration: BoxDecoration(
                    color: goalColor.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      icon,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: goalColor,
                      ),
                    ),
                  ),
                ),
                8.wb,
                // Goal name and date
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 150.w,
                      child: AppText(
                        text: name,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    AppText(
                      text: dateString,
                      color: theme.secondaryText,
                      fontSize: 10.sp,
                    ),
                  ],
                ),
              ],
            ),
            // Progress percentage
            AppText(
              text: '${progress.toStringAsFixed(0)}%',
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: goalColor,
            ),
          ],
        ),

        8.hb,

        // LINEAR PROGRESS BAR
        Container(
          height: 8.h,
          decoration: BoxDecoration(
            color: theme.secondaryText.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(4.r),
          ),
          child: Stack(
            children: [
              // Progress fill
              Container(
                width:
                    MediaQuery.of(context).size.width * 0.7 * (progress / 100),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      goalColor,
                      Color.lerp(goalColor, Colors.white, 0.3)!,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ],
          ),
        ),

        4.hb,

        // Amount information
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Saved amount
            AppText(
              text: 'Saved: \$${savedAmount.toStringAsFixed(0)}',
              fontSize: 11.sp,
              color: goalColor,
            ),

            // Target and remaining
            Row(
              children: [
                AppText(
                  text: 'Target: \$${targetAmount.toStringAsFixed(0)}',
                  fontSize: 11.sp,
                  color: theme.secondaryText,
                ),
                8.wb,
                if (remainingAmount > 0)
                  AppText(
                    text: '(\$${remainingAmount.toStringAsFixed(0)} left)',
                    fontSize: 10.sp,
                    color: theme.secondaryText,
                  ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
