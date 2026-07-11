import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/custom_switch.dart';
import 'package:spender/features/profile/presentation/bottom_sheets/logout_devices_bottomsheet.dart';
import 'package:spender/features/profile/presentation/providers/profile_provider.dart';
import 'package:spender/features/profile/presentation/providers/security_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/toast/toast.dart';

class SecurityView extends StatefulWidget {
  const SecurityView({super.key});

  @override
  State<SecurityView> createState() => _SecurityViewState();
}

class _SecurityViewState extends State<SecurityView> {
  @override
  void initState() {
    super.initState();
    final provider = Provider.of<SecurityProvider>(context, listen: false);
    Future.delayed(const Duration(milliseconds: 100), () {
      if (!mounted) return;
      provider.setValues(context);
    });
  }

  Future<void> updateBiometric(bool value) async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loading(context);
      final provider = Provider.of<SecurityProvider>(context, listen: false);
      await provider.setBiometricEnabled(context: context, value: value);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.biometricUpdatedSuccessfully,
          color: theme.success);
      if (!mounted) return;
      dismissLoading();
    } on MessageException catch (e) {
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
  }

  Future<void> updateTwofactor(bool value) async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loading(context);
      final provider = Provider.of<SecurityProvider>(context, listen: false);
      await provider.setTwoFactorEnabled(context: context, value: value);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.twoFactorUpdatedSuccessfully,
          color: theme.success);
      if (!mounted) return;
      dismissLoading();
    } on MessageException catch (e) {
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: theme.primaryText,
            size: 24.r,
          ),
          onPressed: () => GoRouter.of(context).pop(),
        ),
        title: AppText(
          text: AppLocalizations.of(context)!.security,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            children: [
              // Header Section
              Column(
                children: [
                  Container(
                    width: 90.r,
                    height: 90.r,
                    decoration: BoxDecoration(
                      color: theme.secondaryBackground,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: theme.primary.withValues(alpha: 0.1),
                        width: 2.r,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.security_rounded,
                        color: theme.primary,
                        size: 40.r,
                      ),
                    ),
                  ),
                  12.hb,
                  AppText(
                    text: AppLocalizations.of(context)!.securitySettings,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: theme.primaryText,
                  ),
                  4.hb,
                  AppText(
                    text:
                        AppLocalizations.of(context)!.manageSecurityPreferences,
                    fontSize: 14.sp,
                    color: theme.secondaryText,
                  ),
                ],
              ),
              32.hb,

              // Security Options
              Column(
                children: [
                  // Change Password
                  Consumer<ProfileProvider>(
                    builder: (context, provider, child) =>
                        provider.user?.signinType == SigninTypeEnum.email
                            ? _buildSecurityOption(
                                context,
                                icon: Icons.lock_rounded,
                                title: AppLocalizations.of(context)!
                                    .changePassword,
                                subtitle: AppLocalizations.of(context)!
                                    .changePasswordDescription,
                                onTap: () {
                                  GoRouter.of(context)
                                      .push(RoutePaths.updatePassword);
                                },
                                theme: theme,
                              )
                            : SizedBox(),
                  ),

                  12.hb,

                  // Account Privacy
                  // _buildSecurityOption(
                  //   context,
                  //   icon: Icons.privacy_tip_rounded,
                  //   title: "Account Privacy",
                  //   subtitle:
                  //       "Adjust and personalize your privacy preferences to protect your account",
                  //   onTap: () {},
                  //   theme: theme,
                  // ),
                  // 12.hb,

                  // // Two-Factor Authentication
                  // Consumer<SecurityProvider>(
                  //   builder: (context, provider, child) =>
                  //       _buildToggleSecurityOption(
                  //     context,
                  //     icon: Icons.lock_person_rounded,
                  //     title: "Two-Factor Authentication",
                  //     subtitle:
                  //         "Add an extra layer of security to your account",
                  //     isEnabled: provider.isTwoFactorEnabled,
                  //     onChanged: (value) {
                  //       updateTwofactor(value);
                  //     },
                  //     theme: theme,
                  //   ),
                  // ),
                  // 12.hb,

                  // Biometric Authentication
                  Consumer<SecurityProvider>(
                    builder: (context, provider, child) =>
                        _buildToggleSecurityOption(
                      context,
                      icon: Icons.fingerprint_rounded,
                      title:
                          AppLocalizations.of(context)!.biometricAuthentication,
                      subtitle:
                          AppLocalizations.of(context)!.biometricDescription,
                      isEnabled: provider.isBiometricEnabled,
                      onChanged: (value) {
                        updateBiometric(value);
                      },
                      theme: theme,
                    ),
                  ),
                  12.hb,

                  // Manage Access and Devices
                  _buildSecurityOption(
                    context,
                    icon: Icons.devices_rounded,
                    title: AppLocalizations.of(context)!.manageAccessAndDevices,
                    subtitle:
                        AppLocalizations.of(context)!.manageDevicesDescription,
                    onTap: () {
                      GoRouter.of(context).push(RoutePaths.devices);
                    },
                    theme: theme,
                  ),
                  12.hb,

                  // Sign Out All Devices
                  _buildDangerSecurityOption(
                    context,
                    icon: Icons.logout_rounded,
                    title: AppLocalizations.of(context)!.signOutAllDevices,
                    subtitle: AppLocalizations.of(context)!
                        .signOutAllDevicesDescription,
                    onTap: () async {
                      await showModalBottomSheet<void>(
                        isScrollControlled: true,
                        backgroundColor: Color(0x34000000),
                        context: context,
                        builder: (context) {
                          return GestureDetector(
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              FocusManager.instance.primaryFocus?.unfocus();
                            },
                            child: Padding(
                              padding: MediaQuery.viewInsetsOf(context),
                              child: LogoutDevicesBottomsheet(),
                            ),
                          );
                        },
                      );
                    },
                    theme: theme,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSecurityOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required ThemeColors theme,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: theme.lineColor,
            width: 1.r,
          ),
        ),
        child: Row(
          children: [
            // Icon Container
            Container(
              width: 44.r,
              height: 44.r,
              decoration: BoxDecoration(
                color: theme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Center(
                child: Icon(
                  icon,
                  color: theme.primary,
                  size: 22.r,
                ),
              ),
            ),
            12.wb,

            // Text Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: title,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: theme.primaryText,
                  ),
                  4.hb,
                  AppText(
                    text: subtitle,
                    fontSize: 12.sp,
                    color: theme.secondaryText,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            12.wb,

            // Arrow Icon
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: theme.secondaryText,
              size: 16.r,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleSecurityOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isEnabled,
    required ValueChanged<bool> onChanged,
    required ThemeColors theme,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: theme.lineColor,
          width: 1.r,
        ),
      ),
      child: Row(
        children: [
          // Icon Container
          Container(
            width: 44.r,
            height: 44.r,
            decoration: BoxDecoration(
              color: theme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Center(
              child: Icon(
                icon,
                color: theme.primary,
                size: 22.r,
              ),
            ),
          ),
          12.wb,

          // Text Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: title,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: theme.primaryText,
                ),
                4.hb,
                AppText(
                  text: subtitle,
                  fontSize: 12.sp,
                  color: theme.secondaryText,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          12.wb,

          // Toggle Switch
          CustomSwitch(
            value: isEnabled,
            onChanged: onChanged,
          )
        ],
      ),
    );
  }

  Widget _buildDangerSecurityOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required ThemeColors theme,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: theme.error.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: theme.error.withValues(alpha: 0.2),
            width: 1.r,
          ),
        ),
        child: Row(
          children: [
            // Icon Container
            Container(
              width: 44.r,
              height: 44.r,
              decoration: BoxDecoration(
                color: theme.error.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Center(
                child: Icon(
                  icon,
                  color: theme.error,
                  size: 22.r,
                ),
              ),
            ),
            12.wb,

            // Text Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: title,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: theme.error,
                  ),
                  4.hb,
                  AppText(
                    text: subtitle,
                    fontSize: 12.sp,
                    color: theme.error.withValues(alpha: 0.7),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            12.wb,

            // Arrow Icon
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: theme.error.withValues(alpha: 0.6),
              size: 16.r,
            ),
          ],
        ),
      ),
    );
  }
}
