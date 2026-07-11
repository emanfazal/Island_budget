import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/functions/app_functions.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/history/presentation/widgets/transaction_summary_progress_circle.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';

class TransactionSummarySection extends StatelessWidget {
  const TransactionSummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<AddTransactionProvider>(
      builder: (context, provider, child) {
        final budgetAmount = provider.budget?.amount ?? 0;
        final expense = provider.expense;

        // Calculate percentage spent (can be over 100%)
        int spentPercentage;
        String budgetText;

        if (budgetAmount == 0) {
          // No budget set
          spentPercentage = 0;
          budgetText = AppLocalizations.of(context)!.noBudgetSet;
        } else {
          // Calculate percentage (can be more than 100%)
          spentPercentage = ((expense / budgetAmount) * 100).round();

          // Format budget amount
          final formattedBudget = budgetAmount.toStringAsFixed(0);
          budgetText = '\$${formattedBudget.replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match m) => '${m[1]},',
          )} budget';
        }

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
          child: Container(
            width: double.infinity,
            height: 128.h,
            decoration: BoxDecoration(
              color: theme.secondaryBackground,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              children: [
                // Progress Circle
                TransactionSummaryProgressCircle(),
                12.wb,
                // Summary Details
                Expanded(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildAmountItem(
                              theme: theme,
                              icon: Icons.arrow_upward,
                              iconColor: theme.error,
                              title: AppLocalizations.of(context)!.totalSpent,
                              amount:
                                  '\$ ${AppFunctions.formatNumber(expense)}',
                              onTap: () {
                                // Navigate to all expenses
                              },
                            ),
                            _buildAmountItem(
                              theme: theme,
                              icon: Icons.arrow_downward,
                              iconColor: theme.primary,
                              title: AppLocalizations.of(context)!.totalIncome,
                              amount:
                                  '\$ ${AppFunctions.formatNumber(provider.income)}',
                              onTap: () {
                                // Navigate to all income
                              },
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () {
                            GoRouter.of(context).push(RoutePaths.addBudget,
                                extra: provider.budget);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: AppText(
                                  text: budgetAmount == 0
                                      ? budgetText
                                      : '${AppLocalizations.of(context)!.youHaveSpent} $spentPercentage% ${AppLocalizations.of(context)!.ofYour} $budgetText',
                                  color: spentPercentage > 100
                                      ? theme.error
                                      : theme.secondaryText,
                                  fontSize: 11.sp,
                                  maxLines: 2,
                                ),
                              ),
                              8.wb,
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () {
                                  GoRouter.of(context).push(
                                      RoutePaths.addBudget,
                                      extra: provider.budget);
                                },
                                child: Icon(
                                  Icons.edit,
                                  color: spentPercentage > 100
                                      ? theme.error
                                      : theme.secondaryText,
                                  size: 18.r,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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

  Widget _buildAmountItem({
    required ThemeColors theme,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String amount,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 12.r),
              4.wb,
              AppText(
                text: title,
                color: theme.secondaryText,
                fontSize: 10.sp,
              ),
            ],
          ),
          3.hb,
          AppText(
            text: amount,
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
