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
import 'package:spender/util/enums/app_enums.dart';

class IncomeExpenseManagerCard extends StatelessWidget {
  final List<TransactionModel> transactions;
  final String type; // 'income' or 'expense'

  const IncomeExpenseManagerCard({
    required this.transactions,
    required this.type,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final l10n = AppLocalizations.of(context)!;

    // Filter transactions by type
    final filteredTransactions = transactions.where((transaction) {
      final transactionType =
          transaction.transactionType?.title().toLowerCase();
      return transactionType == type.toLowerCase();
    }).toList();

    // Calculate total amount
    final totalAmount = filteredTransactions.fold<double>(
        0, (sum, transaction) => sum + (transaction.amount ?? 0));

    // Sort transactions by date (newest first)
    filteredTransactions.sort((a, b) {
      if (a.date == null || b.date == null) return 0;
      return b.date!.compareTo(a.date!);
    });

    // Take only top 5 transactions to display
    final topTransactions = filteredTransactions.take(5).toList();

    // Create pie chart data from categories
    final pieChartData =
        _createPieChartData(filteredTransactions, totalAmount, type);

    return AppGlowingContainer(
      width: 1.sw,
      glowColor: theme.primary,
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
                  // Header row (EXACT SAME DESIGN)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: type == 'income'
                            ? AppLocalizations.of(context)!.incomeManager
                            : AppLocalizations.of(context)!.expenseManager,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          AppText(
                            text: l10n.total,
                            color: theme.secondaryText,
                            fontSize: 11.sp,
                          ),
                          4.hb,
                          AppText(
                            text: '\$${totalAmount.toStringAsFixed(2)}',
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500,
                            color:
                                type == 'income' ? theme.primary : theme.error,
                          ),
                        ],
                      ),
                    ],
                  ),
                  10.hb,

                  // Pie Chart section - EXACT DONUT CHART DESIGN FROM FIRST FILE
                  if (filteredTransactions.isNotEmpty && totalAmount > 0)
                    Stack(
                      alignment: AlignmentDirectional.center,
                      children: [
                        // Pie Chart - DONUT CHART
                        SizedBox(
                          width: 370.w,
                          height: 160.h,
                          child: PieChart(
                            PieChartData(
                              sections: pieChartData,
                              centerSpaceRadius: 52.r, // Creates the donut hole
                              sectionsSpace: 3.r,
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
                              color: theme.secondaryText.withValues(alpha: 0.2),
                              width: 10.w,
                            ),
                          ),
                        ),
                      ],
                    )
                  else
                    Container(
                      width: 370.w,
                      height: 160.h,
                      alignment: Alignment.center,
                      child: AppText(
                        text:
                            '${AppLocalizations.of(context)!.no} ${type.toLowerCase()} ${AppLocalizations.of(context)!.dataAvailable}',
                        color: theme.secondaryText,
                        fontSize: 14.sp,
                      ),
                    ),
                ],
              ),
            ),
            10.hb,

            // Transactions list (EXACT SAME DESIGN BUT WITH REAL DATA)
            if (topTransactions.isNotEmpty)
              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.only(bottom: 10.h),
                children: topTransactions.map((transaction) {
                  final amount = transaction.amount ?? 0;
                  final percentage =
                      totalAmount > 0 ? (amount / totalAmount * 100) : 0;
                  final progressWidth = (percentage / 100) * 300.w;

                  return Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: _TransactionCard(
                      transaction: transaction,
                      progressWidth: progressWidth,
                      percentage: percentage.toDouble(),
                      type: type,
                      theme: theme,
                    ),
                  );
                }).toList(),
              )
            else
              Padding(
                padding: EdgeInsets.only(bottom: 20.h),
                child: AppText(
                  text:
                      '${AppLocalizations.of(context)!.no} ${type.toLowerCase()} ${AppLocalizations.of(context)!.transactionsFound}',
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

  // Create pie chart data using CategoryEnum colors - THINNER CURVES
  List<PieChartSectionData> _createPieChartData(
      List<TransactionModel> transactions, double totalAmount, String type) {
    if (transactions.isEmpty || totalAmount == 0) return [];

    // Group transactions by category using CategoryEnum
    final categoryMap = <CategoryEnum, double>{};
    for (final transaction in transactions) {
      final category = transaction.category;
      final amount = transaction.amount ?? 0;
      if (category != null) {
        categoryMap[category] = (categoryMap[category] ?? 0) + amount;
      }
    }

    // Sort categories by amount (highest first)
    final sortedCategories = categoryMap.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final List<PieChartSectionData> sections = [];

    for (final entry in sortedCategories) {
      final category = entry.key;
      final categoryAmount = entry.value;
      final percentage = (categoryAmount / totalAmount * 100);

      // Use category color from CategoryEnum
      final Color categoryColor = category.color;

      sections.add(
        PieChartSectionData(
          color: categoryColor,
          value: percentage,
          radius: 28.r,
          borderSide: BorderSide(
            color: Colors.white,
            width: 1.w,
          ),
          showTitle: false,
        ),
      );
    }

    return sections;
  }
}

class _TransactionCard extends StatelessWidget {
  final TransactionModel transaction;
  final double progressWidth;
  final double percentage;
  final String type;
  final ThemeColors theme;

  const _TransactionCard({
    required this.transaction,
    required this.progressWidth,
    required this.percentage,
    required this.type,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final category = transaction.category;
    final amount = transaction.amount ?? 0;
    final note = transaction.note ?? '';
    final date = transaction.date?.toDate();

    // Use CategoryEnum for icon, title, and color
    final icon = category?.icon ?? Icons.category;
    final categoryTitle = category?.title() ?? "Uncategorized";
    final categoryColor = category?.color ?? Colors.grey;

    // Format date
    final dateString =
        date != null ? DateFormat('MMM dd, yyyy').format(date) : 'No date';

    return Container(
      height: 48.h,
      decoration: BoxDecoration(),
      child: Stack(
        alignment: AlignmentDirectional.centerEnd,
        children: [
          // Background progress bar - USING CATEGORY COLOR
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Container(
              width: progressWidth,
              height: 48.h,
              decoration: BoxDecoration(
                color: categoryColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(8.r),
                  bottomRight: Radius.circular(0.r),
                  topLeft: Radius.circular(8.r),
                  topRight: Radius.circular(0.r),
                ),
              ),
            ),
          ),
          // Content (EXACT SAME DESIGN)
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(12.w, 0, 12.w, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    // Icon container - USING CATEGORY COLOR
                    Container(
                      width: 36.r,
                      height: 36.r,
                      decoration: BoxDecoration(
                        color: categoryColor.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Align(
                        alignment: AlignmentDirectional.center,
                        child: Icon(
                          icon,
                          color: categoryColor,
                          size: 18.r,
                        ),
                      ),
                    ),
                    10.wb,
                    // Title and note/date
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          text: categoryTitle,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        4.hb,
                        AppText(
                          text: note.isNotEmpty ? note : dateString,
                          color: theme.secondaryText,
                          fontSize: 11.sp,
                        ),
                      ],
                    ),
                  ],
                ),
                // Amount and percentage
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AppText(
                      text: '\$${amount.toStringAsFixed(2)}',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    4.hb,
                    AppText(
                      text: '${percentage.toStringAsFixed(1)}%',
                      color: theme.secondaryText,
                      fontSize: 11.sp,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
