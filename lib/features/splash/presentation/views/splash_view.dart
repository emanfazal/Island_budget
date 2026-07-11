import 'dart:math' show pi;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:spender/features/profile/presentation/providers/device_info_provider.dart';
import 'package:spender/features/profile/presentation/providers/logout_provider.dart';
import 'package:spender/features/profile/presentation/providers/profile_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/gen/assets.gen.dart';
import 'package:spender/util/router/paths.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with TickerProviderStateMixin {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      navigate();
    });
  }

  Future<void> navigate() async {
    if (!context.mounted) return;
    final onboardProvider =
        Provider.of<OnboardingProvider>(context, listen: false);

    bool hasSeenOnboard = await onboardProvider.hasSeenOnboarding();
    if (hasSeenOnboard == true) {
      if (FirebaseAuth.instance.currentUser != null) {
        if (!mounted) return;
        final profileProvider =
            Provider.of<ProfileProvider>(context, listen: false);
        await profileProvider.getUser(context);
        if (!mounted) return;
        if (profileProvider.user?.isBioMetricEnbled == true) {
          final deviceInfoProvider =
              Provider.of<DeviceInfoProvider>(context, listen: false);
          final validLogin = await deviceInfoProvider.checkLoginStatus(context);
          if (!mounted) return;
          if (validLogin) {
            GoRouter.of(context).go(RoutePaths.biometric);
          } else {
            final logoutProvider =
                Provider.of<LogoutProvider>(context, listen: false);
            await logoutProvider.logout(context);
          }
        } else {
          final deviceInfoProvider =
              Provider.of<DeviceInfoProvider>(context, listen: false);
          final validLogin = await deviceInfoProvider.checkLoginStatus(context);
          if (!mounted) return;
          if (validLogin) {
            GoRouter.of(context).go(RoutePaths.bottomNavbar);
          } else {
            final logoutProvider =
                Provider.of<LogoutProvider>(context, listen: false);
            await logoutProvider.logout(context);
          }
        }
      } else {
        if (!mounted) return;
        GoRouter.of(context).go(RoutePaths.welcome);
      }
    } else {
      if (!mounted) return;
      GoRouter.of(context).go(RoutePaths.onboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: theme.primaryBackground,
      body: Stack(
        alignment: Alignment.center,
        children: [
          // Circle animation
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: theme.primary,
              shape: BoxShape.circle,
            ),
          )
              .animate(
                onPlay: (controller) => controller.forward(),
              )
              .scale(
                begin: const Offset(0, 0),
                end: const Offset(10, 10),
                curve: Curves.easeInOut,
                delay: 900.ms,
                duration: 1200.ms,
              ),

          // Logo animation
          // Logo animation
          Align(
            child: Image.asset(
              Assets.pngs.spendrLogo.path,
              width: 42,
              height: 42,
              fit: BoxFit.contain,
            )
                .animate(
                  onPlay: (controller) => controller.forward(),
                )
                .then(
                  delay: 0.ms,
                  duration: 900.ms,
                )
                .move(
                  begin: const Offset(0, -120),
                  end: const Offset(0, 0),
                  curve: Curves.bounceOut,
                  duration: 1200.ms,
                )
                .scale(
                  begin: const Offset(0.5, 0.5),
                  end: const Offset(1, 1),
                  curve: Curves.easeInOut,
                  duration: 900.ms,
                )
                // 🔥 Changed this part only
                .custom(
                  duration: 900.ms,
                  delay: 600.ms,
                  curve: Curves.easeInOut,
                  builder: (context, value, child) {
                    final angle = value * pi; // flip horizontally
                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(angle),
                      child: child,
                    );
                  },
                )
                .tint(
                  color: Colors.white,
                  delay: 1200.ms,
                  duration: 600.ms,
                  curve: Curves.easeIn,
                ),
          ),
        ],
      ),
    );
  }
}
