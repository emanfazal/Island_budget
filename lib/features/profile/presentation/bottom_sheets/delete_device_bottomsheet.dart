import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/profile/presentation/providers/device_info_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/gen/assets.gen.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/toast/toast.dart';

class DeleteDeviceBottomsheet extends StatefulWidget {
  final String deviceId;
  const DeleteDeviceBottomsheet({required this.deviceId, super.key});

  @override
  State<DeleteDeviceBottomsheet> createState() =>
      _DeleteDeviceBottomsheetState();
}

class _DeleteDeviceBottomsheetState extends State<DeleteDeviceBottomsheet> {
  /// logout
  Future<void> deleteDevice() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loading(context);
      final provider = Provider.of<DeviceInfoProvider>(context, listen: false);
      await provider.deleteDevice(context: context, deviceId: widget.deviceId);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.deviceDeletedMessage,
          color: theme.success);
      await provider.getDevices();
      if (!mounted) return;
      GoRouter.of(context).pop();
    } on MessageException catch (e) {
      if (!mounted) return;
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: 1.sw,
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          boxShadow: [
            BoxShadow(
              color: Color(0x33000000),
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
            SvgPicture.asset(
              Assets.svgs.logoutVector.path,
              width: 84.r,
              height: 84.r,
            ),
            12.hb,
            AppText(
              text: AppLocalizations.of(context)!.confirmDeleteDevice,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: theme.primaryText,
            ),
            4.hb,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AppText(
                text: AppLocalizations.of(context)!.deleteDeviceConfirmation,
                textAlign: TextAlign.center,
                fontSize: 12.sp,
                color: theme.secondaryText,
                height: 1.3.h,
              ),
            ),
            16.hb,
            Divider(
              height: 1.h,
              color: theme.lineColor,
            ),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      backgroundColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    child: AppText(
                      text: AppLocalizations.of(context)!.cancel,
                      color: theme.primary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      deleteDevice();
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      backgroundColor: const Color(0x1AFF5963),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    child: AppText(
                      text: AppLocalizations.of(context)!.deleteDevice,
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
      ),
    );
  }
}
