import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/profile/presentation/providers/device_info_provider.dart';
import 'package:spender/features/profile/presentation/widgets/android_device_card.dart';
import 'package:spender/features/profile/presentation/widgets/ios_device_card.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

import 'package:tabler_icons/tabler_icons.dart';

class DevicesView extends StatefulWidget {
  const DevicesView({super.key});

  @override
  State<DevicesView> createState() => _DevicesViewState();
}

class _DevicesViewState extends State<DevicesView> {
  @override
  void initState() {
    super.initState();
    final deviceInfoProviider =
        Provider.of<DeviceInfoProvider>(context, listen: false);
    Future.delayed(const Duration(milliseconds: 100),
        () => deviceInfoProviider.getDevices());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Scaffold(
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () {
            GoRouter.of(context).pop();
          },
          child: Container(
            margin: EdgeInsets.only(left: 16.w),
            child: Icon(
              Icons.arrow_back,
              color: theme.primaryText,
            ),
          ),
        ),
        title: AppText(
          text: AppLocalizations.of(context)!.accountDevices,
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        actions: [],
        centerTitle: false,
        elevation: 0.0,
      ),
      body: Consumer<DeviceInfoProvider>(
        builder: (context, provider, child) => SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Android Devices Section
                if (provider.androidDevices.isNotEmpty) ...[
                  Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: AppText(
                      text:
                          '${AppLocalizations.of(context)!.androidDevices} (${provider.androidDevices.length})',
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  ...provider.androidDevices.map((device) => Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: AndroidDeviceCard(device: device),
                      )),
                  24.hb,
                ],

                // iOS Devices Section
                if (provider.iosDevices.isNotEmpty) ...[
                  Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: AppText(
                      text:
                          '${AppLocalizations.of(context)!.appleDevices} (${provider.iosDevices.length})',
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  ...provider.iosDevices.map((device) => Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: IosDeviceCard(device: device),
                      )),
                ],

                // Empty State
                if (provider.androidDevices.isEmpty &&
                    provider.iosDevices.isEmpty)
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            TablerIcons.device_mobile_off,
                            size: 64.sp,
                            color: Colors.grey.shade400,
                          ),
                          16.hb,
                          AppText(
                            text: AppLocalizations.of(context)!
                                .noDevicesConnected,
                            fontSize: 16.sp,
                            color: Colors.grey.shade600,
                          ),
                          8.hb,
                          AppText(
                            text: AppLocalizations.of(context)!
                                .connectDeviceMessage,
                            fontSize: 14.sp,
                            color: Colors.grey.shade500,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
