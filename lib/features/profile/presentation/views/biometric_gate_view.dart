import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/features/profile/presentation/providers/biometric_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:tabler_icons/tabler_icons.dart';

class BiometricGateView extends StatefulWidget {
  const BiometricGateView({super.key});

  @override
  State<BiometricGateView> createState() => _BiometricGateViewState();
}

class _BiometricGateViewState extends State<BiometricGateView> {
  @override
  void initState() {
    super.initState();
    // Trigger initial authentication if available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAndAuthenticate();
    });
  }

  Future<void> _checkAndAuthenticate() async {
    final provider = Provider.of<BiometricProvider>(context, listen: false);
    // If device has biometric or PIN, trigger authentication automatically
    if (provider.hasAnySecurity) {
      final success = await provider.authenticate();
      if (success && mounted) {
        _navigateToHome();
      }
    }
  }

  void _navigateToHome() {
    GoRouter.of(context).go(RoutePaths.bottomNavbar);
  }

  @override
  Widget build(BuildContext context) {
    final biometricProvider = Provider.of<BiometricProvider>(context);
    final theme = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: theme.colors.primaryBackground,
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Name
              Text(
                AppLocalizations.of(context)!.islandBudget,
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w700,
                  color: theme.colors.primaryText,
                ),
              ),
              8.hb,
              Text(
                AppLocalizations.of(context)!.secureFinanceManager,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: theme.colors.secondaryText,
                ),
              ),
              40.hb,

              // Security Status
              if (biometricProvider.isLoading)
                Column(
                  children: [
                    CircularProgressIndicator(
                      color: theme.colors.primary,
                    ),
                    20.hb,
                    Text(
                      AppLocalizations.of(context)!.checkingSecurity,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: theme.colors.secondaryText,
                      ),
                    ),
                  ],
                )
              else if (biometricProvider.isAuthenticating)
                Column(
                  children: [
                    CircularProgressIndicator(
                      color: theme.colors.primary,
                    ),
                    20.hb,
                    Text(
                      biometricProvider.hasScreenLock &&
                              !biometricProvider.hasFaceId &&
                              !biometricProvider.hasFingerprint
                          ? AppLocalizations.of(context)!.enterPinPattern
                          : AppLocalizations.of(context)!
                              .authenticateToContinue,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: theme.colors.secondaryText,
                      ),
                    ),
                  ],
                )
              else
                Column(
                  children: [
                    // Security Icon
                    Container(
                      width: 80.r,
                      height: 80.r,
                      decoration: BoxDecoration(
                        color: theme.colors.secondaryBackground,
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: theme.colors.alternate,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          biometricProvider.hasFaceId
                              ? TablerIcons.face_id
                              : biometricProvider.hasFingerprint
                                  ? TablerIcons.fingerprint
                                  : TablerIcons.lock,
                          size: 40.sp,
                          color: biometricProvider.hasAnySecurity
                              ? theme.colors.primary
                              : theme.colors.secondaryText,
                        ),
                      ),
                    ),
                    20.hb,

                    // Status Text
                    Text(
                      biometricProvider.hasAnySecurity
                          ? '${biometricProvider.detectedSecurityType} ${AppLocalizations.of(context)!.required}'
                          : AppLocalizations.of(context)!.noSecurityFound,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.colors.primaryText,
                      ),
                    ),
                    8.hb,

                    // Authentication Button
                    if (biometricProvider.hasAnySecurity)
                      SizedBox(
                        width: 1.sw,
                        child: ElevatedButton(
                          onPressed: () async {
                            final success =
                                await biometricProvider.authenticate();
                            if (success) {
                              _navigateToHome();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.colors.primary,
                            padding: EdgeInsets.symmetric(vertical: 16.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          child: Text(
                            AppLocalizations.of(context)!.authenticate,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
