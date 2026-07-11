import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_budget/domain/models/category_budget_model.dart';
import 'package:spender/features/add_budget/presentation/providers/add_budget_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';

void showAddCategoryDialog(BuildContext context) {
  final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

  showDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.4),
    builder: (context) => Dialog(
      backgroundColor: theme.secondaryBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      elevation: 0,
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Consumer<AddBudgetProvider>(
        builder: (context, provider, child) {
          /// ✅ Filter category groups that are NOT already added
          final availableGroups = CategoryGroup.values
              .where((group) => !provider.budgetModel.categoryBudgets
                  .any((e) => e.categoryGroup == group))
              .toList();

          return ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: 0.8.sh, // Max 80% of screen height
              maxWidth: 0.9.sw, // Max 90% of screen width
            ),
            child: Container(
              padding: EdgeInsets.all(24.r),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HEADER
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: AppText(
                          text: AppLocalizations.of(context)!.addBudgetCategory,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          color: theme.primaryText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: 32.r,
                          height: 32.r,
                          decoration: BoxDecoration(
                            color: theme.seconderyLite,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close,
                            size: 18.sp,
                            color: theme.secondaryText,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 4.h),

                  AppText(
                    text: AppLocalizations.of(context)!.selectCategoryToAdd,
                    fontSize: 14.sp,
                    color: theme.secondaryText,
                    maxLines: 2,
                  ),

                  SizedBox(height: 24.h),

                  // AVAILABLE CATEGORIES GRID
                  if (availableGroups.isNotEmpty) ...[
                    AppText(
                      text: AppLocalizations.of(context)!.availableCategories,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryText,
                    ),
                    SizedBox(height: 16.h),
                    Expanded(
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: AlwaysScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12.w,
                          mainAxisSpacing: 12.h,
                          childAspectRatio: 0.9,
                          mainAxisExtent: 120.h,
                        ),
                        itemCount: availableGroups.length,
                        itemBuilder: (context, index) {
                          final group = availableGroups[index];

                          return InkWell(
                            onTap: () {
                              // ADD CATEGORY GROUP TO BUDGET
                              List<CategoryBudgetModel> categoryBudgets =
                                  provider.budgetModel.categoryBudgets;

                              categoryBudgets.add(
                                CategoryBudgetModel(
                                  categoryGroup: group,
                                  amount: 0,
                                ),
                              );

                              provider.updateBudgetModel(
                                provider.budgetModel.copyWith(
                                  categoryBudgets: categoryBudgets,
                                ),
                              );

                              Navigator.of(context).pop();
                            },
                            borderRadius: BorderRadius.circular(12.r),
                            child: Container(
                              constraints: BoxConstraints(
                                maxHeight: 120.h,
                              ),
                              decoration: BoxDecoration(
                                color: theme.primaryBackground,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: theme.alternate.withValues(alpha: 0.3),
                                  width: 1.w,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.05),
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(10.r),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // EMOJI CIRCLE
                                    Container(
                                      width: 42.r,
                                      height: 42.r,
                                      decoration: BoxDecoration(
                                        color:
                                            group.color.withValues(alpha: 0.1),
                                        shape: BoxShape.circle,
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        group.emoji,
                                        style: TextStyle(fontSize: 20.sp),
                                      ),
                                    ),

                                    SizedBox(height: 8.h),

                                    // GROUP NAME
                                    Flexible(
                                      child: AppText(
                                        text: group.displayName,
                                        color: theme.primaryText,
                                        fontSize: 11.sp, // Reduced font size
                                        fontWeight: FontWeight.w600,
                                        textAlign: TextAlign.center,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ] else ...[
                    // EMPTY STATE
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 40.h),
                      constraints: BoxConstraints(
                        minHeight: 200.h,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: 48.sp,
                            color: theme.primary.withValues(alpha: 0.3),
                          ),
                          SizedBox(height: 16.h),
                          AppText(
                            text: AppLocalizations.of(context)!
                                .allCategoriesAdded,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: theme.primaryText,
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 8.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: AppText(
                              text: AppLocalizations.of(context)!
                                  .allCategoriesAddedMessage,
                              fontSize: 14.sp,
                              color: theme.secondaryText,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  24.hb,

                  // ACTION BUTTONS
                  SizedBox(
                    height: 48.h, // Fixed height for button row
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.seconderyLite,
                            foregroundColor: theme.secondaryText,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 10.h,
                            ),
                            elevation: 0,
                            minimumSize: Size(100.w, 40.h),
                          ),
                          child: AppText(
                            text: AppLocalizations.of(context)!.cancel,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}
