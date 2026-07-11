import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

Future<ImageSource?> imageSourceBottomSheet(BuildContext context) async {
  final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

  return showModalBottomSheet<ImageSource>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          width: 1.sw,
          decoration: BoxDecoration(
            color: theme.secondaryBackground,
            boxShadow: [
              BoxShadow(
                color: const Color(0x33000000),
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

              /// Title
              AppText(
                text: AppLocalizations.of(context)!.selectImageSource,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: theme.primaryText,
              ),

              4.hb,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: AppText(
                  text: AppLocalizations.of(context)!.chooseImageSource,
                  textAlign: TextAlign.center,
                  fontSize: 12.sp,
                  height: 1.3,
                  color: theme.secondaryText,
                ),
              ),

              16.hb,
              Divider(height: 1.h, color: theme.lineColor),

              /// Photo Library
              _sheetButton(
                context,
                icon: CupertinoIcons.photo_on_rectangle,
                text: AppLocalizations.of(context)!.photoLibrary,
                onTap: () => Navigator.pop(context, ImageSource.gallery),
              ),

              Divider(height: 1.h, color: theme.lineColor),

              /// Camera
              _sheetButton(
                context,
                icon: CupertinoIcons.camera,
                text: AppLocalizations.of(context)!.camera,
                onTap: () => Navigator.pop(context, ImageSource.camera),
              ),

              Divider(height: 1.h, color: theme.lineColor),

              /// Cancel Button (Red)
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: AppText(
                  text: AppLocalizations.of(context)!.cancel,
                  color: theme.error,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              10.hb,
            ],
          ),
        ),
      );
    },
  );
}

/// Reusable button styled like the DeleteDeviceBottomsheet actions
Widget _sheetButton(
  BuildContext context, {
  required IconData icon,
  required String text,
  required VoidCallback onTap,
}) {
  final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

  return InkWell(
    onTap: onTap,
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 12.w),
      child: Row(
        children: [
          Icon(icon, size: 22.r, color: theme.primary),
          12.wb,
          AppText(
            text: text,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: theme.primaryText,
          ),
        ],
      ),
    ),
  );
}
