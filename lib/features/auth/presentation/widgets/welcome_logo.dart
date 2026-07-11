import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/gen/assets.gen.dart';
import 'package:spender/l10n/app_localizations.dart';

class WelcomeLogo extends StatelessWidget {
  final bool showSubtitle;
  const WelcomeLogo({super.key, this.showSubtitle = true});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Column(
      children: [
        Container(
          width: 100.w,
          height: 140.h,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0x00FFFFFF), theme.primary],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(0.0, -1.0),
              end: AlignmentDirectional(0, 1.0),
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(200.r),
              bottomRight: Radius.circular(200.r),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.only(bottom: 15.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width: 70.r,
                  height: 70.r,
                  decoration: BoxDecoration(
                    color: theme.secondaryBackground,
                    shape: BoxShape.circle,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Image.asset(
                          Assets.pngs.logo.path,
                          width: 48.r,
                          height: 48.r,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Column(
          children: [
            12.hb,
            AppText(
              text: AppLocalizations.of(context)!.getStartedTitle,
              color: theme.primaryText,
              fontSize: 24.sp,
              fontWeight: FontWeight.w600,
            ),
            if (showSubtitle)
              AppText(
                text: AppLocalizations.of(context)!.loginNowDescription,
                textAlign: TextAlign.center,
                color: theme.secondaryText,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
          ],
        ),
      ],
    );
  }
}
