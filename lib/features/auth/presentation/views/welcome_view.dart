import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/auth/presentation/providers/auth_provider.dart';
import 'package:spender/features/auth/presentation/providers/google_signin_provider.dart';
import 'package:spender/features/auth/presentation/providers/welcome_animation_provider.dart';
import 'package:spender/features/auth/presentation/widgets/simple_login_tile.dart';
import 'package:spender/features/auth/presentation/widgets/social_login_tile.dart';
import 'package:spender/features/auth/presentation/widgets/welcome_logo.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/gen/assets.gen.dart';
import 'package:spender/helpers/notifications/notification_helper.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/toast/toast.dart';

class WelcomeView extends StatefulWidget {
  const WelcomeView({super.key});

  @override
  State<WelcomeView> createState() => _WelcomeViewState();
}

class _WelcomeViewState extends State<WelcomeView>
    with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    final provider =
        Provider.of<WelcomeAnimationProvider>(context, listen: false);
    Future.delayed(const Duration(milliseconds: 10), () {
      provider.initAnimations(this);

      initNotification();
    });
  }

  Future<void> initNotification() async {
    final notification = NotificationServices();

    await notification.requestAndRegisterNotification();
  }

  Future<void> googleSignin() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loading(context);
      final provider =
          Provider.of<GoogleSigninProvider>(context, listen: false);
      await provider.siginWithGoogle(context: context);
      if (!mounted) return;

      showToast(
          msg: AppLocalizations.of(context)!.signInSuccess,
          color: theme.success);
    } on MessageException catch (e) {
      if (!mounted) return;
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.read<ThemeProvider>().colors;

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      body: SafeArea(
        child: Consumer<WelcomeAnimationProvider>(
          builder: (context, provider, child) => Column(
            children: [
              const WelcomeLogo(),
              32.hb,

              /// ===== Social Sign-in Buttons =====
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  children: [
                    SocialButton(
                      logo: Assets.svgs.googlelogo.path,
                      title: AppLocalizations.of(context)!.continueWithGoogle,
                      onTap: () {
                        googleSignin();
                      },
                      animationInfo: provider.animations[WelcomeAnimationEnum
                          .socialSignInOnPageLoadAnimation1.name]!,
                    ),
                    14.hb,
                    if (Platform.isIOS)
                      Column(
                        children: [
                          SocialButton(
                            logo: Assets.svgs.applelogo.path,
                            title:
                                AppLocalizations.of(context)!.continueWithApple,
                            color: theme.primaryText,
                            onTap: () {},
                            animationInfo: provider.animations[
                                WelcomeAnimationEnum
                                    .socialSignInOnPageLoadAnimation2.name]!,
                          ),
                          14.hb,
                        ],
                      ),
                    SimpleButton(
                      icon: Icons.mail_outline,
                      title: AppLocalizations.of(context)!.loginWithUsername,
                      onTap: () {
                        context
                            .read<AuthProvider>()
                            .changeTab(AuthTabEnum.signin);
                        GoRouter.of(context).push(RoutePaths.auth);
                      },
                      animationInfo: provider.animations[WelcomeAnimationEnum
                          .containerOnPageLoadAnimation1.name]!,
                    ),
                    // 14.hb,
                    // SimpleButton(
                    //   icon: Icons.phone_outlined,
                    //   title: AppLocalizations.of(context)!.login_with_number,
                    //   onTap: () {},
                    //   animationInfo: provider.animations[WelcomeAnimationEnum
                    //       .containerOnPageLoadAnimation2.name]!,
                    // ),
                  ],
                ),
              ),

              24.hb,

              /// ===== Footer: Signup Link =====
              GestureDetector(
                onTap: () {
                  context.read<AuthProvider>().changeTab(AuthTabEnum.signup);
                  GoRouter.of(context).push(RoutePaths.auth);
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: RichText(
                    text: TextSpan(
                      text: AppLocalizations.of(context)!.dontHaveAccount,
                      style: TextStyle(
                        color: theme.secondaryText,
                        fontSize: 12.sp,
                      ),
                      children: [
                        TextSpan(
                          text: AppLocalizations.of(context)!.signUp,
                          style: TextStyle(
                            color: theme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const Spacer(),

              /// ===== Footer Policy Links =====
              Padding(
                padding: EdgeInsets.only(bottom: 24.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _FooterLink(
                        text: AppLocalizations.of(context)!.privacyPolicy,
                        theme: theme, onTap: () {
    GoRouter.of(context)
        .push(RoutePaths.privacyPolicy);

                    },),
                    8.wb,
                    Container(
                      width: 4.w,
                      height: 4.w,
                      decoration: BoxDecoration(
                        color: theme.secondaryText,
                        shape: BoxShape.circle,
                      ),
                    ),
                    8.wb,
                    _FooterLink(
                        text: AppLocalizations.of(context)!.termsOfService,
                        theme: theme, onTap: () {

                      GoRouter.of(context)
                          .push(RoutePaths.termsAndConditions);
                    },),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String text;
  final ThemeColors theme;
  final VoidCallback onTap;

  const _FooterLink({
    required this.text,
    required this.theme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AppText(
        text: text,
        fontSize: 12.sp,
        color: theme.primary,
        fontWeight: FontWeight.w300,
      ),
    );
  }
}
