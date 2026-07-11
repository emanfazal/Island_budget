import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/custom_switch.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class NotificationPreferenceTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  const NotificationPreferenceTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      width: 1.sw,
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          SizedBox(width: 10.w),
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: theme.primaryBackground,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Center(
              child: Icon(
                icon,
                color: theme.secondaryText,
                size: 20.r,
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: title,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
                AppText(
                  text: subtitle,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: theme.secondaryText,
                ),
              ],
            ),
          ),
          CustomSwitch(value: value, onChanged: onChanged)
        ],
      ),
    );
  }
}
