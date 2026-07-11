import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_account/presentation/providers/account_detail_provider.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/history/presentation/widgets/category_pie_chart.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/add_account/presentation/providers/account_detail_provider.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/history/presentation/widgets/category_pie_chart.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';

class AccountCategorySection extends StatelessWidget {
  const AccountCategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AccountDetailProvider>(context);
    final theme = Provider.of<ThemeProvider>(context).colors;

    final expenseTransactions = provider.filteredDailyTransactions
        .where((tx) => tx.transactionType == TransactionTypeEnum.expense)
        .toList();


    // Debugging: Print filtered expense transactions
    print("Filtered Expense Transactions: ${expenseTransactions.length}");
    expenseTransactions.forEach((transaction) {
      print("Transaction Category: ${transaction.category?.title()}");
    });

    // If no expense transactions, show message
    if (expenseTransactions.isEmpty) {
      print('No expense transactions found');
      return _buildNoExpensesMessage(theme, context);
    }

    // Calculate category totals
    final categoryTotals = _calculateCategoryTotals(expenseTransactions);
    final totalExpense =
    categoryTotals.values.fold(0.0, (sum, amount) => sum + amount);

    // Prepare data for pie chart
    final chartData = _prepareChartData(categoryTotals, totalExpense);

    // Debugging: Check category totals and chart data
    print("Category Totals: $categoryTotals");
    print("Chart Data Categories: ${chartData.categories}");
    print("Chart Data Values: ${chartData.values}");
    print("Chart Data Colors: ${chartData.colors}");

    return ListView(
      children: [
        // Pie Chart Section
        if (chartData.categories.isNotEmpty)
          _buildPieChartSection(theme, chartData),
        if (chartData.categories.isNotEmpty) 10.hb,
        // Category Grid
        _buildCategoryGrid(theme, categoryTotals, expenseTransactions),
      ],
    );
  }

  Widget _buildNoExpensesMessage(ThemeColors theme, BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.account_balance_wallet_outlined,
            size: 64.r,
            color: theme.secondaryText,
          ),
          16.hb,
          Text(
            AppLocalizations.of(context)!.noExpensesYet,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: theme.secondaryText,
            ),
          ),
          8.hb,
          Text(
            AppLocalizations.of(context)!.expenseCategoriesPlaceholder,
            style: TextStyle(
              fontSize: 14.sp,
              color: theme.secondaryText,
            ),
          ),
        ],
      ),
    );
  }

  Map<CategoryEnum, double> _calculateCategoryTotals(
      List<TransactionModel> transactions) {
    final Map<CategoryEnum, double> totals = {};

    for (final transaction in transactions) {
      if (transaction.category != null && transaction.amount != null) {
        totals.update(
          transaction.category!,
              (value) => value + transaction.amount!,
          ifAbsent: () => transaction.amount!,
        );
      }
    }

    return totals;
  }

  ChartData _prepareChartData(
      Map<CategoryEnum, double> categoryTotals, double totalExpense) {
    final values = <double>[];
    final colors = <Color>[];
    final categories = <CategoryEnum>[];

    // Sort categories by amount (descending) and take top 8 for pie chart
    final sortedEntries = categoryTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final topCategories = sortedEntries.take(8).toList();

    for (final entry in topCategories) {
      values.add(entry.value);
      colors.add(entry.key.color);
      categories.add(entry.key);
    }

    return ChartData(
      values: values,
      colors: colors,
      categories: categories,
      totalExpense: totalExpense,
    );
  }

  Widget _buildPieChartSection(ThemeColors theme, ChartData chartData) {
    return Container(
      width: double.infinity,
      height: 176.h,
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          // Pie Chart Widget
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(10.w, 10.h, 0.0, 10.h),
            child: CategoryPieChart(
              values: chartData.values,
              colors: chartData.colors,
            ),
          ),
          20.wb,
          // Category List
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: _buildCategoryList(theme, chartData),
            ),
          ),
          10.wb
        ],
      ),
    );
  }

  Widget _buildCategoryList(ThemeColors theme, ChartData chartData) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: chartData.categories.length,
      itemBuilder: (context, index) {
        final category = chartData.categories[index];
        final amount = chartData.values[index];
        final percentage = chartData.totalExpense > 0
            ? (amount / chartData.totalExpense * 100).toStringAsFixed(1)
            : '0.0';

        return Padding(
          padding: EdgeInsets.only(bottom: 4.h),
          child: _CategoryListItem(
            color: category.color,
            title: category.title(),
            percentage: '$percentage %',
          ),
        );
      },
    );
  }

  Widget _buildCategoryGrid(
      ThemeColors theme,
      Map<CategoryEnum, double> categoryTotals,
      List<TransactionModel> transactions) {
    // Calculate transaction counts per category
    final categoryCounts = <CategoryEnum, int>{};
    for (final transaction in transactions) {
      if (transaction.category != null) {
        categoryCounts.update(
          transaction.category!,
              (value) => value + 1,
          ifAbsent: () => 1,
        );
      }
    }

    // Sort categories by total amount (descending)
    final sortedCategories = categoryTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10.w,
        mainAxisSpacing: 10.h,
        childAspectRatio: 1.5,
      ),
      itemCount: sortedCategories.length,
      itemBuilder: (context, index) {
        final entry = sortedCategories[index];
        final category = entry.key;
        final amount = entry.value;
        final count = categoryCounts[category] ?? 0;

        return _CategoryGridItem(
          category: category,
          amount: amount,
          count: count,
        );
      },
    );
  }
}


class ChartData {
  final List<double> values;
  final List<Color> colors;
  final List<CategoryEnum> categories;
  final double totalExpense;

  ChartData({
    required this.values,
    required this.colors,
    required this.categories,
    required this.totalExpense,
  });
}


class _CategoryListItem extends StatelessWidget {
  final Color color;
  final String title;
  final String percentage;

  const _CategoryListItem({
    required this.color,
    required this.title,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Row(
      children: [
        Container(
          width: 12.r,
          height: 12.r,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        8.wb,
        Expanded(
          child: AppText(
            text: title,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        AppText(
          text: percentage,
          fontSize: 12.sp,
          color: theme.secondaryText,
        ),
      ],
    );
  }
}

class _CategoryGridItem extends StatelessWidget {
  final CategoryEnum category;
  final double amount;
  final int count;

  const _CategoryGridItem({
    required this.category,
    required this.amount,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Container(
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: theme.alternate,
          width: 1.w,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32.r,
                  height: 32.r,
                  decoration: BoxDecoration(
                    color: category.color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    category.icon,
                    color: category.color,
                    size: 18.r,
                  ),
                ),
                8.wb,
                Expanded(
                  child: AppText(
                    text: category.title(),
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    maxLines: 2,
                  ),
                ),
              ],
            ),
            12.hb,
            AppText(
              text: '\$ ${amount.toStringAsFixed(2)}',
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
            ),
            4.hb,
            AppText(
              text: '${count}x',
              color: theme.secondaryText,
              fontSize: 11.sp,
            ),
          ],
        ),
      ),
    );
  }
}


