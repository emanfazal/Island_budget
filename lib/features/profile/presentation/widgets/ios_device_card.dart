import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_glowing_container.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/profile/domain/models/ios_device_model.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:tabler_icons/tabler_icons.dart';

class IosDeviceCard extends StatelessWidget {
  final IosDeviceModel device;
  const IosDeviceCard({required this.device, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return AppGlowingContainer(
      glowColor: theme.primary,
      backgroundColor: theme.secondaryBackground,
      borderColor: theme.alternate,
      glowTopLeft: true,
      glowBottomLeft: true,
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    TablerIcons.brand_apple,
                    size: 24.sp,
                    color: Colors.black,
                  ),
                  12.wb,
                  AppText(
                    text: device.name ?? 'Unknown Device',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 8.w,
                  vertical: 4.h,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: AppText(
                  text: AppLocalizations.of(context)!.active,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
          12.hb,
          Row(
            children: [
              AppText(
                text: '${AppLocalizations.of(context)!.model}:',
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade600,
              ),
              8.wb,
              Expanded(
                child: AppText(
                  text: device.model ?? 'Unknown',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          8.hb,
          Row(
            children: [
              AppText(
                text: '${AppLocalizations.of(context)!.system}:',
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade600,
              ),
              8.wb,
              Expanded(
                child: AppText(
                  text: device.systemName ?? 'Unknown',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          8.hb,
          Row(
            children: [
              AppText(
                text: '${AppLocalizations.of(context)!.systemVersion}:',
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade600,
              ),
              8.wb,
              Expanded(
                child: AppText(
                  text: device.systemVersion ?? 'Unknown',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          16.hb,
          AppFilledButton(
            text: AppLocalizations.of(context)!.deleteDevice,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
