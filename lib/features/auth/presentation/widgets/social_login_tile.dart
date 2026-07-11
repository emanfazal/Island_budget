import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/animation/animation_util.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class SocialButton extends StatelessWidget {
  final String logo;
  final String title;
  final Color? color;
  final AnimationInfo animationInfo;

  final VoidCallback onTap;

  const SocialButton({
    required this.logo,
    required this.title,
    required this.onTap,
    required this.animationInfo,
    this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: onTap,
      child: Container(
        height: 56.h,
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          borderRadius: BorderRadius.circular(12.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: theme.primaryBackground,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Center(
                child: SvgPicture.asset(
                  logo,
                  width: 22.w,
                  height: 22.w,
                  colorFilter: color != null
                      ? ColorFilter.mode(color!, BlendMode.srcIn)
                      : null,
                ),
              ),
            ),
            12.wb,
            Expanded(
              child: AppText(
                text: title,
                fontSize: 14.sp,
                color: theme.primaryText,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ).animateOnPageLoad(animationInfo),
    );
  }
}
