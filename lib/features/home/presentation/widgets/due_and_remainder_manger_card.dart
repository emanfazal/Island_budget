import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/functions/app_functions.dart';
import 'package:spender/common/widgets/app_glowing_container.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_reminder/presentation/providers/add_reminder_provider.dart';
import 'package:spender/features/home/presentation/widgets/due_and_remainder_card_slider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';

class DueAndRemainderMangerCard extends StatelessWidget {
  const DueAndRemainderMangerCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return AppGlowingContainer(
      height: 200.h,
      glowColor: theme.primary,
      backgroundColor: theme.secondaryBackground,
      borderColor: theme.alternate,
      glowTopLeft: true,
      glowBottomLeft: true,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  text: AppLocalizations.of(context)!.duesAndReminders,
                  color: theme.primaryText,
                  fontWeight: FontWeight.w500,
                  fontSize: 15.sp,
                ),
                InkWell(
                  onTap: () {
                    GoRouter.of(context).push(RoutePaths.addReminder);
                  },
                  borderRadius: BorderRadius.circular(8.r),
                  child: Icon(
                    Icons.add,
                    color: theme.primaryText,
                    size: 22.sp,
                  ),
                ),
              ],
            ),
          ),
          10.hb,
          Expanded(child: DueAndRemainderCardSlider()),
          5.hb,
          Consumer<AddReminderProvider>(
            builder: (context, provider, child) => InkWell(
              onTap: () => GoRouter.of(context).push(RoutePaths.allReminders),
              child: Padding(
                padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 5.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      text:
                          "${AppLocalizations.of(context)!.total}: \$ ${AppFunctions.formatNumber(provider.totalDue)}",
                      color: theme.secondaryText,
                      fontWeight: FontWeight.w600,
                      fontSize: 12.sp,
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: theme.secondaryText,
                      size: 18.sp,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
