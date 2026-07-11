import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_glowing_container.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/l10n/app_localizations.dart';

class IncomeExpenseBar extends StatefulWidget {
  final List<TransactionModel> transactions;
  const IncomeExpenseBar({required this.transactions, super.key});

  @override
  State<IncomeExpenseBar> createState() => _IncomeExpenseBarState();
}

class _IncomeExpenseBarState extends State<IncomeExpenseBar> {
  int _touchedIndex = -1;
  late List<String> _xAxisLabels;
  late List<double> _incomeData;
  late List<double> _expenseData;
  late double _netIncome;

  @override
  void initState() {
    super.initState();
    _initializeChartData();
  }

  @override
  void didUpdateWidget(IncomeExpenseBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.transactions != oldWidget.transactions) {
      _initializeChartData();
    }
  }

  void _initializeChartData() {
    // Get last 7 days
    final now = DateTime.now();
    final List<DateTime> last7Days = [];
    for (int i = 6; i >= 0; i--) {
      last7Days.add(DateTime(now.year, now.month, now.day - i));
    }

    // Initialize X-axis labels (short day names)
    _xAxisLabels = last7Days.map((date) {
      return DateFormat('E').format(date);
    }).toList();

    // Initialize data arrays
    _incomeData = List.filled(7, 0.0);
    _expenseData = List.filled(7, 0.0);

    // Calculate income and expense for each day
    for (final transaction in widget.transactions) {
      if (transaction.date == null || transaction.amount == null) continue;

      final transactionDate = transaction.date!.toDate();
      final transactionDay = DateTime(
        transactionDate.year,
        transactionDate.month,
        transactionDate.day,
      );

      // Find which day index this transaction belongs to
      for (int i = 0; i < last7Days.length; i++) {
        if (_isSameDay(transactionDay, last7Days[i])) {
          if (_isIncomeTransaction(transaction)) {
            _incomeData[i] += transaction.amount!;
          } else {
            _expenseData[i] += transaction.amount!;
          }
          break;
        }
      }
    }

    // Calculate net income (total income - total expense)
    final totalIncome = _incomeData.reduce((a, b) => a + b);
    final totalExpense = _expenseData.reduce((a, b) => a + b);
    _netIncome = totalIncome - totalExpense;
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  bool _isIncomeTransaction(TransactionModel transaction) {
    return transaction.transactionType?.title().toLowerCase() == 'income';
  }

  // Find max value for Y-axis scaling with better rounding
  double _getMaxY() {
    final maxIncome = _incomeData.reduce((a, b) => a > b ? a : b);
    final maxExpense = _expenseData.reduce((a, b) => a > b ? a : b);
    final maxValue = maxIncome > maxExpense ? maxIncome : maxExpense;

    if (maxValue == 0) return 100;

    // Find the order of magnitude
    final magnitude =
        pow(10, maxValue.toStringAsFixed(0).length - 1).toDouble();

    // Round up to nearest nice number with 25% padding
    double normalized = (maxValue * 1.25) / magnitude;

    // Round up to nice intervals
    if (normalized <= 1.0) return 1.0 * magnitude;
    if (normalized <= 2.0) return 2.0 * magnitude;
    if (normalized <= 5.0) return 5.0 * magnitude;
    if (normalized <= 10.0) return 10.0 * magnitude;
    if (normalized <= 20.0) return 20.0 * magnitude;
    if (normalized <= 50.0) return 50.0 * magnitude;

    return 100.0 * magnitude;
  }

  // Get Y-axis interval that gives 4-5 nice intervals
  double _getYInterval() {
    final maxY = _getMaxY();

    if (maxY <= 10) return 2;
    if (maxY <= 20) return 5;
    if (maxY <= 50) return 10;
    if (maxY <= 100) return 20;
    if (maxY <= 200) return 50;
    if (maxY <= 500) return 100;
    if (maxY <= 1000) return 200;
    if (maxY <= 2000) return 500;
    if (maxY <= 5000) return 1000;
    if (maxY <= 10000) return 2000;
    if (maxY <= 20000) return 5000;
    if (maxY <= 50000) return 10000;
    if (maxY <= 100000) return 20000;
    if (maxY <= 200000) return 50000;
    if (maxY <= 500000) return 100000;
    if (maxY <= 1000000) return 200000;
    if (maxY <= 2000000) return 500000;

    return maxY / 4;
  }

  // Format Y-axis labels properly
  String _formatYLabel(double value) {
    if (value >= 1000000) {
      final mValue = value / 1000000;
      return mValue % 1 == 0
          ? '\$${mValue.toInt()}M'
          : '\$${mValue.toStringAsFixed(1)}M';
    } else if (value >= 1000) {
      final kValue = value / 1000;
      return kValue % 1 == 0
          ? '\$${kValue.toInt()}K'
          : '\$${kValue.toStringAsFixed(1)}K';
    } else if (value >= 100) {
      return '\$${value.toInt()}';
    } else {
      return '\$${value.toStringAsFixed(0)}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final l10n = AppLocalizations.of(context)!;
    final maxY = _getMaxY();
    final yInterval = _getYInterval();

    return ClipRRect(
      borderRadius: BorderRadius.circular(10.r),
      child: AppGlowingContainer(
        width: 1.sw,
        height: 370.h,
        glowColor: theme.primary,
        backgroundColor: theme.secondaryBackground,
        borderColor: theme.alternate,
        glowTopLeft: true,
        glowBottomLeft: true,
        child: Align(
          alignment: AlignmentDirectional.center,
          child: Padding(
            padding: EdgeInsets.all(1.r),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: theme.secondaryBackground,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: theme.secondaryBackground,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(12.r),
                  child: Column(
                    children: [
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text: AppLocalizations.of(context)!.incomeExpense,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                      20.hb,

                      // Net Income
                      Column(
                        children: [
                          AppText(
                            text: AppLocalizations.of(context)!.netIncome,
                            color: theme.secondaryText,
                            fontSize: 12.sp,
                          ),
                          6.hb,
                          AppText(
                            text: '\$${_netIncome.toStringAsFixed(2)}',
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w500,
                            color:
                                _netIncome >= 0 ? theme.primary : theme.error,
                          ),
                        ],
                      ),
                      20.hb,

                      // Chart area
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  left: 0.w,
                                  right: 10.w,
                                  top: 15.h,
                                  bottom: 5.h,
                                ),
                                child: _buildChart(theme, maxY, yInterval),
                              ),
                            ),
                            8.hb,

                            // X-axis labels (all 7 days in one row)
                            Padding(
                              padding: EdgeInsets.only(left: 50.w, right: 10.w),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: _xAxisLabels.map((label) {
                                  return Expanded(
                                    child: SizedBox(
                                      child: AppText(
                                        text: label,
                                        color: theme.secondaryText,
                                        fontSize: 11.sp,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                      20.hb,

                      // Legend
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 8.r,
                                height: 8.r,
                                decoration: BoxDecoration(
                                  color: theme.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              4.wb,
                              AppText(
                                text: l10n.income,
                                color: theme.secondaryText,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                          24.wb,
                          Row(
                            children: [
                              Container(
                                width: 8.r,
                                height: 8.r,
                                decoration: BoxDecoration(
                                  color: theme.error,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              4.wb,
                              AppText(
                                text: l10n.expense,
                                color: theme.secondaryText,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChart(ThemeColors theme, double maxY, double yInterval) {
    return Container(
      padding: EdgeInsets.only(
        top: 12.h,
        bottom: 8.h,
      ),
      child: BarChart(
        BarChartData(
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              tooltipBorder: BorderSide(color: theme.alternate, width: 1.w),
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final value = rod.toY;
                final label = rodIndex == 0 ? 'Income' : 'Expense';
                final color = rodIndex == 0 ? theme.primary : theme.error;

                return BarTooltipItem(
                  '$label: \$${value.toStringAsFixed(2)}\n',
                  TextStyle(
                    color: color,
                    fontWeight: FontWeight.w600,
                    fontSize: 12.sp,
                  ),
                  children: [
                    TextSpan(
                      text: _xAxisLabels[group.x.toInt()],
                      style: TextStyle(
                        color: theme.secondaryText,
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                );
              },
            ),
            touchCallback: (FlTouchEvent event, barTouchResponse) {
              setState(() {
                if (!event.isInterestedForInteractions ||
                    barTouchResponse == null ||
                    barTouchResponse.spot == null) {
                  _touchedIndex = -1;
                  return;
                }
                _touchedIndex = barTouchResponse.spot!.touchedBarGroupIndex;
              });
            },
          ),
          titlesData: FlTitlesData(
            rightTitles: const AxisTitles(),
            topTitles: const AxisTitles(),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 56.w,
                interval: yInterval,
                getTitlesWidget: (value, meta) {
                  // Only show labels at interval steps and within bounds
                  if (value == 0 || (value % yInterval).abs() < 0.001) {
                    // Add extra padding to top and bottom labels
                    final isBottomLabel = value == 0;
                    final isTopLabel = (value - maxY).abs() < 0.001;

                    return Container(
                      height: 24.h,
                      alignment: Alignment.centerRight,
                      padding: EdgeInsets.only(
                        right: 6.w,
                        top: isBottomLabel ? 4.h : 0,
                        bottom: isTopLabel ? 4.h : 0,
                      ),
                      child: AppText(
                        text: _formatYLabel(value),
                        color: theme.secondaryText,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                        textAlign: TextAlign.right,
                      ),
                    );
                  }
                  return const SizedBox();
                },
              ),
            ),
          ),
          borderData: FlBorderData(
            show: true,
            border: Border.all(
              color: Colors.transparent,
            ),
          ),
          barGroups: _buildBarGroups(theme),
          gridData: FlGridData(
            drawVerticalLine: false,
            horizontalInterval: yInterval,
            getDrawingHorizontalLine: (value) {
              // Don't draw grid lines at top and bottom to avoid cutting
              if (value == 0 || (value - maxY).abs() < 0.001) {
                return FlLine(color: Colors.transparent);
              }
              return FlLine(
                color: theme.secondaryText.withValues(alpha: 0.15),
                strokeWidth: 1,
                dashArray: [5, 5],
              );
            },
          ),
          alignment: BarChartAlignment.spaceAround, // Better spacing for 7 bars
          groupsSpace: 8.w, // Space between day groups
          maxY: maxY,
          minY: 0,
          extraLinesData: ExtraLinesData(
            horizontalLines: [
              HorizontalLine(
                y: 0,
                color: Colors.transparent,
                strokeWidth: 0,
              ),
              HorizontalLine(
                y: maxY,
                color: Colors.transparent,
                strokeWidth: 0,
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<BarChartGroupData> _buildBarGroups(ThemeColors theme) {
    return List.generate(_incomeData.length, (index) {
      final isTouched = index == _touchedIndex;
      final double income = _incomeData[index];
      final double expense = _expenseData[index];

      return BarChartGroupData(
        x: index,
        groupVertically: false,
        barsSpace: 6.w, // Space between income and expense bars
        barRods: [
          // Income bar
          BarChartRodData(
            toY: income,
            color: isTouched
                ? theme.primary.withValues(alpha: 0.9)
                : theme.primary,
            width: 14.w, // Slightly thinner bars to fit 7 in frame
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(4.r),
              topRight: Radius.circular(4.r),
            ),
          ),
          // Expense bar
          BarChartRodData(
            toY: expense,
            color: isTouched ? theme.error.withValues(alpha: 0.9) : theme.error,
            width: 14.w, // Slightly thinner bars to fit 7 in frame
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(4.r),
              topRight: Radius.circular(4.r),
            ),
          ),
        ],
        showingTooltipIndicators: isTouched ? [0, 1] : [],
      );
    });
  }
}
