import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/util/enums/app_enums.dart';

class SelectAccountCategory extends StatelessWidget {
  const SelectAccountCategory({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
        spacing: 10.h,
        children: AccountCategoryEnum.values.map((category) {
          return _CategoryCard(
            category: category,
          );
        }).toList());
  }
}

class _CategoryCard extends StatelessWidget {
  final AccountCategoryEnum category;

  const _CategoryCard({
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<AddAccountProvider>(
      builder: (context, provider, child) => InkWell(
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () {
          provider.selectCategory(category);
        },
        child: Container(
          padding: EdgeInsets.all(20.r),
          decoration: BoxDecoration(
            color: theme.primaryBackground,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: provider.selectedCategory == category
                  ? theme.primary
                  : theme.alternate,
              width: 1.5.w,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 56.r,
                height: 56.r,
                decoration: BoxDecoration(
                  color: theme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: AppText(
                    text: category.icon(),
                    fontSize: 24.sp,
                  ),
                ),
              ),
              16.wb,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: category.title(),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    4.hb,
                    AppText(
                      text: category.subTitle(),
                      fontSize: 12.sp,
                      color: theme.secondaryText,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: theme.secondaryText,
                size: 18.r,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
