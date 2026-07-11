import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    required this.text,
    required this.onTap,
    super.key,
    this.width,
    this.height,
    this.color,
    this.backgroundColor,
    this.borderRadius,
    this.textColor,
    this.icon,
    this.isIconFirst = true,
    this.spaceBetweenIconAndText,
  });

  final String text;
  final VoidCallback onTap;
  final double? width;
  final double? height;
  final Color? color;
  final Color? textColor;
  final Color? backgroundColor;
  final double? borderRadius;

  final Widget? icon;
  final bool isIconFirst;
  final double? spaceBetweenIconAndText;

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    final spacing = SizedBox(width: spaceBetweenIconAndText ?? 4.w);

    final buttonContent = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null && isIconFirst) ...[
          icon!,
          spacing,
        ],
        Text(
          text,
          style: TextStyle(
            color: textColor ?? theme.primary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (icon != null && !isIconFirst) ...[
          spacing,
          icon!,
        ],
      ],
    );

    return OutlinedButton(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(Colors.transparent),
        side: WidgetStateProperty.all(
          BorderSide(color: color ?? theme.primary),
        ),
        minimumSize:
            WidgetStateProperty.all(Size(width?.w ?? 325.w, height ?? 50.h)),
        maximumSize:
            WidgetStateProperty.all(Size(width?.w ?? 325.w, height ?? 50.h)),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 15.r),
          ),
        ),
      ),
      onPressed: onTap,
      child: buttonContent,
    );
  }
}
