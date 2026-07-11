import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/functions/app_functions.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_budget/domain/models/category_budget_model.dart';
import 'package:spender/features/home/presentation/widgets/dotted_divider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';

class HomeBudgetCard extends StatelessWidget {
  final CategoryBudgetModel categoryBudget;
  const HomeBudgetCard({
    required this.categoryBudget,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Container(
      width: 150.w,
      height: 307.h,
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: theme.alternate),
      ),
      padding: EdgeInsets.all(12.r),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// ───── TOP ─────
          Column(

            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 32.w,
                height: 32.w,
                decoration: BoxDecoration(
                  color: categoryBudget.categoryGroup.color
                      .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                alignment: Alignment.center,
                child: Text(
                  categoryBudget.categoryGroup.emoji,
                  style: TextStyle(fontSize: 16.sp),
                ),
              ),
              6.hb,
              AppText(
                text: categoryBudget.categoryGroup.displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                color: theme.primaryText,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),

          /// ───── MIDDLE ─────
          AppText(
            text: '\$${AppFunctions.formatNumber(categoryBudget.amount)}',
            color: theme.success,
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
          ),

          /// ───── BOTTOM ─────
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text:
                '${_getSubcategoryCount(categoryBudget.categoryGroup)} ${AppLocalizations.of(context)!.subcategories}',
                color: theme.secondaryText,
                fontSize: 11.sp,
              ),
              3.hb,

              /// DOTTED DIVIDER
              DottedDivider(
                color: theme.alternate,
                height: 1,
                dashWidth: 4.w,
                dashSpace: 3.w,
              ),

              3.hb,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    text: DateFormat("hh:mm a").format(DateTime.now()),
                    color: theme.secondaryText,
                    fontSize: 11.sp,
                  ),
                  AppText(
                    text: DateFormat("dd, MMM").format(DateTime.now()),
                    color: theme.secondaryText,
                    fontSize: 11.sp,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  int _getSubcategoryCount(CategoryGroup group) {
    return CategoryEnum.values.where((cat) => cat.group == group).length;
  }
}

