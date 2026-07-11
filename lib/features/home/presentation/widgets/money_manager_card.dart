import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/functions/app_functions.dart';
import 'package:spender/common/widgets/app_glowing_container.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_budget/presentation/providers/add_budget_provider.dart';
import 'package:spender/features/home/presentation/widgets/budget_card_slider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:tabler_icons/tabler_icons.dart';
class MoneyManagerCard extends StatefulWidget {
  const MoneyManagerCard({super.key});

  @override
  State<MoneyManagerCard> createState() => _MoneyManagerCardState();
}

class _MoneyManagerCardState extends State<MoneyManagerCard> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<AddBudgetProvider>(
      builder: (context, budget, _) {
        return AppGlowingContainer(
          width: 1.sw,
          height: 270.h,
          glowColor: theme.primary,
          backgroundColor: theme.secondaryBackground,
          borderColor: theme.alternate,
          glowBottom: true,
          child: Stack(
            clipBehavior: Clip.none,
            children: [

              /// ───────── GLASS + GRADIENT BACKGROUND ─────────
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Container(
                        width: 1.sw,
                        height: 270.h,
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide.none, // No border on top
                            left: BorderSide.none, // No border on left
                            right: BorderSide.none, // No border on right

                          ),
                          gradient: RadialGradient(
                            center: const Alignment(0.23, -0.1),
                            radius: 1.2,

                            colors: [
                              theme.primary1,
                              theme.secondaryBackground,
                            ],
                            stops: const [0.0, 0.7],
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: 14,
                          sigmaY: 14,
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: theme.secondaryBackground
                                .withValues(alpha: 0.65),
                            border: Border(
                              top: BorderSide.none, // No border on top
                              left: BorderSide.none, // No border on left
                              right: BorderSide.none, // No border on right

                            ),
                          ),

                          width: 1.sw,
                          height: 270.h,

                        ),
                      ),
                    ),
                  ],
                ),
              ),

              /// ───────── MAIN CONTENT ─────────
              Padding(
                padding: EdgeInsets.all(14.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context, theme, budget),
                    18.hb,
                    _buildExpenseIncome(context, theme, budget),
                    24.hb,
                    SizedBox(height: 40.h),

                    /// Add Budget
                    InkWell(
                      onTap: () => GoRouter.of(context)
                          .push(RoutePaths.addBudget),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 32.w,
                            height: 32.w,
                            decoration: BoxDecoration(
                              color: theme.seconderyLite,
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              TablerIcons.plus,
                              color: theme.primary,
                              size: 18.sp,
                            ),
                          ),
                          6.hb,
                          AppText(
                            text:
                            AppLocalizations.of(context)!.addBudget,
                            fontSize: 10.sp,
                            color: theme.secondaryText,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              /// ───────── FLOATING SLIDER ─────────
              Positioned(
                left: 70.w,
                right: 14.w,
                bottom: -45.h,
                child: const BudgetCardSlider(),
              ),
            ],
          ),
        );
      },
    );
  }

  /// HEADER
  Widget _buildHeader(
      BuildContext context,
      dynamic theme,
      AddBudgetProvider budget,
      ) {
    return InkWell(
      onTap: () => budget.selectBudgetMonthYear(context),
      borderRadius: BorderRadius.circular(8.r),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(TablerIcons.chart_bar,
                  color: theme.secondaryText, size: 18.sp),
              6.wb,
              AppText(
                text: AppLocalizations.of(context)!.moneyManager,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: theme.secondaryText,
              ),
              4.wb,
              Icon(TablerIcons.chevron_right,
                  color: theme.primary, size: 16.sp),
              4.wb,
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [theme.primary, theme.primary, theme.primary, theme.primary], // Your gradient colors
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  stops: [0.0, 0.3, 0.6, 1.0], // Adjusted stops for a smooth gradient blend
                ).createShader(bounds),
                child: AppText(
                  text: '${DateFormat('MMMM').format(budget.selectedMonthYear)} ',

                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white, // Use white to make the gradient visible
                ),
              )

            ],
          ),
          Container(
            width: 28.w,
            height: 28.w,
            decoration: BoxDecoration(
              color: theme.seconderyLite,
              borderRadius: BorderRadius.circular(8.r),
            ),
            alignment: Alignment.center,
            child: Icon(TablerIcons.chevron_right,
                color: theme.primary, size: 18.sp),
          ),
        ],
      ),
    );
  }

  /// EXPENSE / INCOME
  Widget _buildExpenseIncome(
      BuildContext context,
      dynamic theme,
      AddBudgetProvider budget,
      ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(TablerIcons.arrow_up_right,
                    color: theme.error, size: 16.sp),
                6.wb,
                AppText(
                  text: AppLocalizations.of(context)!.expense,
                  fontSize: 12.sp,
                  color: theme.secondaryText,
                ),
              ],
            ),
            6.hb,
            AppText(
              text:
              '\$ ${AppFunctions.formatNumber(budget.expense)}',
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: theme.primaryText,
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              children: [
                Icon(TablerIcons.arrow_down_right,
                    color: theme.primary, size: 16.sp),
                6.wb,
                AppText(
                  text: AppLocalizations.of(context)!.income,
                  fontSize: 12.sp,
                  color: theme.secondaryText,
                ),
              ],
            ),
            6.hb,
            AppText(
              text:
              '\$ ${AppFunctions.formatNumber(budget.income)}',
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: theme.primaryText,
            ),
          ],
        ),
      ],
    );
  }
}
