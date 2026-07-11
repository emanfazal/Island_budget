import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_outlined_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/l10n/app_localizations.dart';

class AppExitDialog extends StatelessWidget {
  const AppExitDialog({
    super.key,
    this.color,
  });

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      actionsAlignment: MainAxisAlignment.spaceEvenly,
      title: AppText(
        text: AppLocalizations.of(context)!.confirm,
        color: color ?? Colors.blue,
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
        textAlign: TextAlign.center,
      ),
      content: Text(
        AppLocalizations.of(context)!.exitConfirmationMessage,
        style: TextStyle(
          color: Colors.black,
          fontSize: 16.sp,
        ),
        textAlign: TextAlign.center,
      ),
      actions: [
        AppFilledButton(
          text: AppLocalizations.of(context)!.yes,
          onTap: SystemNavigator.pop,
          width: 100.w,
          height: 40.h,
        ),
        AppOutlinedButton(
          text: AppLocalizations.of(context)!.no,
          onTap: () => GoRouter.of(context).pop(),
          width: 100.w,
          height: 40.h,
        ),
        20.hb,
      ],
    );
  }
}
