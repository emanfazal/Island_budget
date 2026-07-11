import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/features/add_budget/domain/models/category_budget_model.dart';
import 'package:spender/features/add_budget/presentation/providers/add_budget_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';

void editCategoryBudget(
    BuildContext context, CategoryGroup categoryGroup, double currentAmount) {
  final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
  final TextEditingController amountController =
      TextEditingController(text: currentAmount.toStringAsFixed(2));

  showDialog<void>(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: theme.secondaryBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Consumer<AddBudgetProvider>(
        builder: (context, provider, child) => Container(
          padding: EdgeInsets.all(20.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header with Emoji and Group Name
              Row(
                children: [
                  Container(
                    width: 32.r,
                    height: 32.r,
                    decoration: BoxDecoration(
                      color: categoryGroup.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      categoryGroup.emoji,
                      style: TextStyle(fontSize: 16.sp),
                    ),
                  ),
                  12.wb,
                  Expanded(
                    child: AppText(
                      text:
                          '${AppLocalizations.of(context)!.edit} ${categoryGroup.displayName} ${AppLocalizations.of(context)!.budget}',
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryText,
                    ),
                  ),
                ],
              ),
              16.hb,
              CustomTextFormField(
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                controller: amountController,
                hintText: AppLocalizations.of(context)!.amount,
              ),
              20.hb,
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: AppText(
                      text: AppLocalizations.of(context)!.cancel,
                      fontSize: 14.sp,
                      color: theme.secondaryText,
                    ),
                  ),
                  12.wb,
                  AppFilledButton(
                    text: AppLocalizations.of(context)!.save,
                    onTap: () {
                      final amount = double.tryParse(amountController.text);
                      if (amount != null && amount >= 0) {
                        final budgetCategories =
                            provider.budgetModel.categoryBudgets;

                        // Remove existing budget for this category group
                        budgetCategories.removeWhere((element) =>
                            element.categoryGroup == categoryGroup);

                        // Add updated budget
                        budgetCategories.add(CategoryBudgetModel(
                          categoryGroup: categoryGroup,
                          amount: amount,
                        ));

                        provider
                            .updateBudgetModel(provider.budgetModel.copyWith(
                          categoryBudgets: budgetCategories,
                        ));
                        provider.calculateAmountText();
                        GoRouter.of(context).pop();
                      } else {
                        // Show error for invalid amount
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: AppText(
                              text: AppLocalizations.of(context)!
                                  .enterValidAmount,
                              color: Colors.white,
                            ),
                            backgroundColor: theme.error,
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
