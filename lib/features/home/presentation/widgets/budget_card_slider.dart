import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_budget/presentation/providers/add_budget_provider.dart';
import 'package:spender/features/bottomNavbar/presentation/providers/bottom_navbar_provider.dart';
import 'package:spender/features/home/presentation/widgets/home_budget_card.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:tabler_icons/tabler_icons.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/add_budget/presentation/providers/add_budget_provider.dart';
import 'package:spender/features/home/presentation/widgets/home_budget_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_budget/presentation/providers/add_budget_provider.dart';
import 'package:spender/features/bottomNavbar/presentation/providers/bottom_navbar_provider.dart';
import 'package:spender/features/home/presentation/widgets/home_budget_card.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:tabler_icons/tabler_icons.dart';

class BudgetCardSlider extends StatelessWidget {
  const BudgetCardSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<AddBudgetProvider>(
      builder: (context, provider, child) => SizedBox(
        height: 145.h,
        child: provider.budgetModel.categoryBudgets.isEmpty
            ? Container(
          margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          width: 1.sw,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: theme.primaryBackground,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 30.h,
                width: 30.h,
                decoration: BoxDecoration(
                  color: theme.alternate,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  TablerIcons.plus,
                  color: theme.primaryText,
                  size: 24.sp,
                ),
              ),
              10.hb,
              AppText(
                text: AppLocalizations.of(context)!.noBudgetsYet,
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
                color: theme.primaryText,
              ),
            ],
          ),
        )
            : SingleChildScrollView(
          clipBehavior: Clip.none,
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              10.wb,
              ...provider.budgetModel.categoryBudgets.map(
                    (budget) => Padding(
                  padding: EdgeInsets.only(right: 9.w),
                  child: InkWell(
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    onTap: () {
                      final homeProvider =
                      Provider.of<BottomNavbarProvider>(context,
                          listen: false);
                      homeProvider.selectTab(
                          context: context,
                          tab: homeProvider.homeTabs[2]);
                    },
                    child: HomeBudgetCard(
                      categoryBudget: budget,
                    ),
                  ),
                ),
              ),

              /// See All Card
              InkWell(
                onTap: () {
                  GoRouter.of(context).push(RoutePaths.addBudget);
                },
                borderRadius: BorderRadius.circular(8.r),
                child: Container(
                  width: 130.w,
                  height: 300.h,
                  decoration: BoxDecoration(
                    color: theme.secondaryBackground,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: theme.alternate,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(6.r),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 32.w,
                          height: 32.w,
                          decoration: BoxDecoration(
                            color: theme.primaryBackground,
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            TablerIcons.arrow_right,
                            color: theme.primary,
                            size: 20.sp,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        AppText(
                          text: AppLocalizations.of(context)!.seeAll,
                          color: theme.primaryText,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 24.w),
            ],
          ),
        ),
      ),
    );
  }
}
