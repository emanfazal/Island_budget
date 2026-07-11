import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class SettingOptionTile extends StatefulWidget {
  const SettingOptionTile({
    required this.icon,
    required this.title,
    this.textColor,
    this.subtitle,
    super.key,
  });

  final Widget? icon;
  final String? title;
  final String? subtitle;
  final Color? textColor;

  @override
  State<SettingOptionTile> createState() => _SettingOptionTileState();
}

class _SettingOptionTileState extends State<SettingOptionTile> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 34.r,
                height: 34.r,
                decoration: BoxDecoration(
                  color: theme.primaryBackground,
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: widget.icon,
              ),
              12.wb,
              AppText(
                text: widget.title ?? 'NA',
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: widget.textColor ?? theme.primaryText,
              ),
            ],
          ),
          Row(
            children: [
              if (widget.subtitle != null)
                AppText(
                  text: widget.subtitle!,
                  fontSize: 12.sp,
                  color: theme.secondaryText,
                ),
              5.wb,
              Icon(
                Icons.chevron_right,
                color: theme.secondaryText,
                size: 20.sp,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
