import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_outlined_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:tabler_icons/tabler_icons.dart';

class LinkReminderBottomsheet extends StatefulWidget {
  const LinkReminderBottomsheet({super.key});

  @override
  State<LinkReminderBottomsheet> createState() =>
      _LinkReminderBottomsheetState();
}

class _LinkReminderBottomsheetState extends State<LinkReminderBottomsheet> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: 1.sw,
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          boxShadow: [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 20.r,
              spreadRadius: 12.r,
            ),
          ],
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            16.hb,
            AppText(
              text: AppLocalizations.of(context)!.linkReminder,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: theme.primaryText,
            ),
            4.hb,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AppText(
                text: AppLocalizations.of(context)!.linkReminderMessage,
                textAlign: TextAlign.center,
                fontSize: 12.sp,
                color: theme.secondaryText,
                height: 1.3.h,
              ),
            ),
            16.hb,
            Divider(
              height: 1.h,
              color: theme.lineColor,
            ),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                spacing: 10.w,
                children: [
                  Expanded(
                      child: AppOutlinedButton(
                          text: AppLocalizations.of(context)!.no,
                          icon: Icon(
                            TablerIcons.x,
                            size: 16.r,
                            color: theme.primary,
                          ),
                          onTap: () {
                            GoRouter.of(context).pop(false);
                          })),
                  Expanded(
                    child: AppFilledButton(
                      text: AppLocalizations.of(context)!.link,
                      onTap: () {
                        GoRouter.of(context).pop(true);
                      },
                      icon: Icon(
                        TablerIcons.check,
                        size: 16.r,
                        color: theme.primaryText,
                      ),
                    ),
                  )
                ],
              ),
            ),
            10.hb,
          ],
        ),
      ),
    );
  }
}
