import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

// Generic function to show delete confirmation
Future<bool> showDeleteConfirmation({
  required BuildContext context,
  required String title,
  required String message,
  required String cancelText,
  required String deleteText,
}) async {
  return await showModalBottomSheet<bool>(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (context) => DeleteConfirmationBottomsheet(
          title: title,
          message: message,
          cancelText: cancelText,
          deleteText: deleteText,
        ),
      ) ??
      false;
}

class DeleteConfirmationBottomsheet extends StatelessWidget {
  final String title;
  final String message;
  final String cancelText;
  final String deleteText;

  const DeleteConfirmationBottomsheet({
    required this.title,
    required this.message,
    required this.cancelText,
    required this.deleteText,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    return Container(
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.0.r),
          topRight: Radius.circular(12.0.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          16.hb,
          AppText(
            text: title,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: theme.primaryText,
          ),
          4.hb,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: AppText(
              text: message,
              textAlign: TextAlign.center,
              fontSize: 12.sp,
              color: theme.secondaryText,
            ),
          ),
          16.hb,
          Divider(height: 1.h, color: theme.lineColor),
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: AppText(
                    text: cancelText,
                    color: theme.primary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: AppText(
                    text: deleteText,
                    color: theme.error,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          10.hb,
        ],
      ),
    );
  }
}
