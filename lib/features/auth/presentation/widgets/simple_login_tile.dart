import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/animation/animation_util.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class SimpleButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final AnimationInfo animationInfo;
  final VoidCallback onTap;

  const SimpleButton({
    required this.icon,
    required this.title,
    required this.onTap,
    required this.animationInfo,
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
              child: Icon(icon, color: theme.primaryText, size: 20.sp),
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
            Icon(Icons.chevron_right, color: theme.secondaryText, size: 20.sp),
          ],
        ),
      ),
    ).animateOnPageLoad(animationInfo);
  }
}
