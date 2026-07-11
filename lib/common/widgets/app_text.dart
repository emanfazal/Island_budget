import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class AppText extends StatelessWidget {
  const AppText({
    required this.text,
    super.key,
    this.fontWeight,
    this.fontSize,
    this.color,
    this.fontStyle,
    this.textDirection,
    this.textAlign,
    this.textDecoration,
    this.overflow,
    this.maxLines,
    this.height,
    this.decorationColor,
  });

  final String text;
  final FontWeight? fontWeight;
  final double? fontSize;
  final double? height;
  final Color? color;
  final FontStyle? fontStyle;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final TextDecoration? textDecoration;
  final TextOverflow? overflow;
  final int? maxLines;
  final Color? decorationColor;

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize?.sp ?? 12.sp,
        fontWeight:fontWeight??FontWeight.normal,
           // Default weight to normal
        color: color ?? theme.primaryText,  // Default color to primaryText from theme
        fontFamily: 'Inter',
        letterSpacing: 1,  // Adjust letter spacing to match design

        decoration: textDecoration ?? TextDecoration.none,
        decorationColor: decorationColor,
        height: height,
      ),
      textAlign: textAlign,
      textDirection: textDirection ?? TextDirection.ltr,
      overflow: overflow,
      maxLines: maxLines,
    );
  }
}
