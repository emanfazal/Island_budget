import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

OverlayEntry? _overlayEntry;

void loading(BuildContext context) {
  final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
  if (_overlayEntry != null) return;
  _overlayEntry = OverlayEntry(
    builder: (context) => Container(
      color: Colors.white.withValues(alpha: 0.5),
      child: Center(
        child: CircularProgressIndicator(
          color: theme.primary,
        ),
      ),
    ),
  );

  Overlay.of(context).insert(_overlayEntry!);
}

void loadingWithText(BuildContext context, String text) {
  final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
  if (_overlayEntry != null) return;
  _overlayEntry = OverlayEntry(
    builder: (context) => Container(
      color: Colors.white.withValues(alpha: 0.5),
      child: Scaffold(
        backgroundColor: Colors.white.withValues(alpha: 0.5),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                color: theme.primary,
              ),
              12.hb,
              AppText(text: text, color: theme.primaryText, fontSize: 14.sp),
            ],
          ),
        ),
      ),
    ),
  );

  Overlay.of(context).insert(_overlayEntry!);
}

void dismissLoading() {
  if (_overlayEntry == null) return;
  _overlayEntry?.remove();
  _overlayEntry = null;
}
