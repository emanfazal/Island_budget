import 'dart:io';
import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_check_box.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/email_input_field.dart';
import 'package:spender/common/widgets/name_input_field.dart';
import 'package:spender/common/widgets/password_input_field.dart';
import 'package:spender/features/auth/presentation/providers/auth_provider.dart';
import 'package:spender/features/auth/presentation/providers/google_signin_provider.dart';
import 'package:spender/features/auth/presentation/providers/signin_provider.dart';
import 'package:spender/features/auth/presentation/providers/signup_provider.dart';
import 'package:spender/features/auth/presentation/widgets/auth_selection_tab.dart';
import 'package:spender/features/auth/presentation/widgets/social_login_button.dart';
import 'package:spender/features/auth/presentation/widgets/welcome_logo.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/gen/assets.gen.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/toast/toast.dart';

class AuthView extends StatefulWidget {
  const AuthView({super.key});

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
  }

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController signinEmailController = TextEditingController();
  final TextEditingController signinpasswordController =
      TextEditingController();
  final TextEditingController signupNameController = TextEditingController();
  final TextEditingController signupEmailController = TextEditingController();
  final TextEditingController signupPasswordController =
      TextEditingController();
  bool isAgree = false;

  @override
  void dispose() {
    signinEmailController.dispose();
    signinpasswordController.dispose();
    signupNameController.dispose();
    signupEmailController.dispose();
    signupPasswordController.dispose();
    super.dispose();
  }

  Future<void> signin() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    final provider = Provider.of<SigninProvider>(context, listen: false);

    try {
      final success = await provider.signin(
        context: context,
        email: signinEmailController.text,
        password: signinpasswordController.text,
      );

      if (!success || !mounted) return;

      showToast(
        msg: AppLocalizations.of(context)!.signInSuccess,
        color: theme.success,
      );
    } on MessageException catch (e) {
      if (!mounted) return;

      showToast(
        msg: e.messageEnum.message(context),
        color: theme.error,
      );
    }
  }

  Future<void> signup() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loading(context);
      final provider = Provider.of<SignupProvider>(context, listen: false);
      await provider.signup(
        context: context,
        name: signupNameController.text,
        email: signupEmailController.text,
        password: signupPasswordController.text,
      );
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.signUpSuccess,
          color: theme.success);
    } on MessageException catch (e) {
      if (!mounted) return;
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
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
      backgroundColor: theme.secondaryBackground,
      body: SafeArea(
        child: Consumer<AuthProvider>(
          builder: (context, provider, child) => Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.hb,
                  if (GoRouter.of(context).canPop())
                    InkWell(
                      onTap: () {
                        GoRouter.of(context).pop();
                      },
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),
                    ),
                  Center(child: WelcomeLogo(showSubtitle: false)),
                  32.hb,
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          AuthSelectionTab(),
                          15.hb,
                          if (provider.isSelectedTab(AuthTabEnum.signin))
                            EmailInputField(
                              controller: signinEmailController,
                              hintText: AppLocalizations.of(context)!.email,
                            ),
                          10.hb,
                          if (provider.isSelectedTab(AuthTabEnum.signin))
                            PasswordInputField(
                              hintText: AppLocalizations.of(context)!.password,
                              controller: signinpasswordController,
                            ),
                          if (provider.isSelectedTab(AuthTabEnum.signup))
                            NameInputField(
                              controller: signupNameController,
                              hintText: AppLocalizations.of(context)!.name,
                            ),
                          10.hb,
                          if (provider.isSelectedTab(AuthTabEnum.signup))
                            EmailInputField(
                              controller: signupEmailController,
                              hintText: AppLocalizations.of(context)!.email,
                            ),
                          10.hb,
                          if (provider.isSelectedTab(AuthTabEnum.signup))
                            PasswordInputField(
                              controller: signupPasswordController,
                              hintText: AppLocalizations.of(context)!.password,
                            ),
                          10.hb,
                          if (provider.isSelectedTab(AuthTabEnum.signin))
                            Row(
                              children: [
                                // AppCheckBox(value: true, onChanged: (_) {}),
                                // 10.wb,
                                // AppText(
                                //     text: AppLocalizations.of(context)!
                                //         .rememberMe,
                                //     fontSize: 12.sp,
                                //     color: theme.secondaryText),
                                Spacer(),
                                GestureDetector(
                                  onTap: () {
                                    GoRouter.of(context)
                                        .push(RoutePaths.resetPassword);
                                  },
                                  child: AppText(
                                    text: AppLocalizations.of(context)!
                                        .forgotPassword,
                                    fontSize: 12.sp,
                                    color: theme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              ],
                            ),
                          if (provider.isSelectedTab(AuthTabEnum.signup))
                            Row(
                              children: [
                                AppCheckBox(
                                    value: isAgree,
                                    onChanged: (_) {
                                      setState(() => isAgree = !isAgree);
                                    }),
                                10.wb,
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: "${AppLocalizations.of(context)!.consentProcessing} ",
                                          style: TextStyle(
                                            color: theme.primaryText,
                                            fontSize: 14.sp,
                                          ),
                                        ),
                                        TextSpan(
                                          text: "${AppLocalizations.of(context)!.personalData} ",
                                          style: TextStyle(
                                            color: theme.primary,
                                            fontSize: 14.sp,
                                            decoration: TextDecoration.underline,

                                          ),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {
                                              GoRouter.of(context)
                                                  .push(RoutePaths.termsAndConditions);                                            },
                                        ),
                                        TextSpan(
                                          text: "${AppLocalizations.of(context)!.andAccept} ",
                                          style: TextStyle(
                                            color: theme.primaryText,
                                            fontSize: 14.sp,
                                          ),
                                        ),
                                        TextSpan(
                                          text: AppLocalizations.of(context)!.privacyPolicy,
                                          style: TextStyle(
                                            color: theme.primary,
                                            fontSize: 14.sp,
                                            decoration: TextDecoration.underline,
                                          ),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {
                                              GoRouter.of(context)
                                                  .push(RoutePaths.privacyPolicy);                                            },
                                        ),
                                      ],
                                    ),
                                  )

                                )
                              ],
                            ),
                          15.hb,
                          if (provider.isSelectedTab(AuthTabEnum.signup))
                            AppFilledButton(
                                text: AppLocalizations.of(context)!.signUp,
                                onTap: () {
                                  if (isAgree) {
                                    if (formKey.currentState!.validate()) {
                                      signup();
                                    }
                                  } else {
                                    formKey.currentState!.validate();
                                    showToast(
                                        msg: AppLocalizations.of(context)!
                                            .pleaseAgreeToPrivacyPolicy,
                                        color: theme.error);
                                  }
                                }),
                          if (provider.isSelectedTab(AuthTabEnum.signin))
                            AppFilledButton(
                                text: AppLocalizations.of(context)!.signIn,
                                onTap: () {
                                  if (formKey.currentState!.validate()) {
                                    signin();
                                  }
                                }),
                          20.hb,
                          if (provider.isSelectedTab(AuthTabEnum.signin))
                            Row(
                              children: [
                                Expanded(
                                  child: Divider(
                                    thickness: 1.h,
                                    color: theme.secondaryText,
                                  ),
                                ),
                                AppText(
                                  text: AppLocalizations.of(context)!
                                      .orContinueWith,
                                  fontSize: 12.sp,
                                  color: theme.secondaryText,
                                ),
                                Expanded(
                                  child: Divider(
                                    thickness: 1.h,
                                    color: theme.secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          10.hb,
                          if (provider.isSelectedTab(AuthTabEnum.signin))
                            Row(
                              spacing: 12.w,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: SocialLoginBtnWidget(
                                    logo: Assets.svgs.facebook.path,
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () {
                                      googleSignin();
                                    },
                                    child: SocialLoginBtnWidget(
                                      logo: Assets.svgs.googlelogo.path,
                                    ),
                                  ),
                                ),
                                if (Platform.isIOS)
                                  Expanded(
                                    child: SocialLoginBtnWidget(
                                      logo: Assets.svgs.applelogo.path,
                                      color: theme.primaryText,
                                    ),
                                  ),
                              ],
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
      ),
    );
  }
}
