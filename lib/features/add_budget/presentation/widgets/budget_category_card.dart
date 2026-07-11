import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_budget/presentation/dialogs/edit_categoty_budget_dialog.dart';
import 'package:spender/features/add_budget/presentation/providers/add_budget_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:tabler_icons/tabler_icons.dart';

class BudgetCategoryCard extends StatelessWidget {
  final CategoryGroup categoryGroup;
  final double amount;
  const BudgetCategoryCard(
      {required this.categoryGroup, required this.amount, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return InkWell(
      onTap: () {
        editCategoryBudget(context, categoryGroup, amount);
      },
      borderRadius: BorderRadius.circular(8.r),
      child: Consumer<AddBudgetProvider>(
        builder: (context, provider, child) => Container(
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: theme.secondaryBackground,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            children: [
              // Category Group Emoji
              Container(
                width: 40.r,
                height: 40.r,
                decoration: BoxDecoration(
                  color: categoryGroup.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                alignment: Alignment.center,
                child: Text(
                  categoryGroup.emoji,
                  style: TextStyle(fontSize: 18.sp),
                ),
              ),
              12.wb,
              // Category Group Name
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: categoryGroup.displayName,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: theme.primaryText,
                    ),
                    4.hb,
                    AppText(
                      text:
                          '${_getSubcategoryCount(categoryGroup)} ${AppLocalizations.of(context)!.subcategories}',
                      fontSize: 11.sp,
                      color: theme.secondaryText,
                    ),
                  ],
                ),
              ),
              // Budget Amount
              Container(
                decoration: BoxDecoration(
                  color: theme.secondaryText.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 8.r, vertical: 4.r),
                child: AppText(
                  text: '\$ ${amount.toStringAsFixed(2)}',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: theme.primaryText,
                ),
              ),
              8.wb,

              /// Remove icon
              GestureDetector(
                onTap: () {
                  final budgetCats = provider.budgetModel.categoryBudgets;
                  budgetCats.removeWhere(
                      (element) => element.categoryGroup == categoryGroup);
                  provider.updateBudgetModel(provider.budgetModel
                      .copyWith(categoryBudgets: budgetCats));
                  provider.calculateAmountText();
                },
                child: Icon(
                  TablerIcons.x,
                  color: theme.secondaryText,
                  size: 16.r,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  int _getSubcategoryCount(CategoryGroup group) {
    return CategoryEnum.values.where((cat) => cat.group == group).length;
  }
}
