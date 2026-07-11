import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/email_input_field.dart';
import 'package:spender/features/auth/presentation/providers/reset_password_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/toast/toast.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> sendResetPasswordLink() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loading(context);
      final resetPasswordProvider =
          Provider.of<ResetPasswordProvider>(context, listen: false);
      await resetPasswordProvider.resetpassword(
          context: context, email: _emailController.text);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.resetpasswordLinkSent,
          color: theme.success);
    } on MessageException catch (e) {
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
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              /// ===== Top Content =====
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    10.hb,

                    /// Back Button
                    InkWell(
                      borderRadius: BorderRadius.circular(10.r),
                      onTap: () => GoRouter.of(context).pop(),
                      child: Container(
                        width: 40.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: theme.primaryBackground,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Icon(
                          Icons.arrow_back,
                          color: theme.primaryText,
                          size: 22.sp,
                        ),
                      ),
                    ),

                    24.hb,

                    /// Title
                    AppText(
                      text: AppLocalizations.of(context)!.resetPasswordTitle,
                      color: theme.primaryText,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                    ),

                    8.hb,

                    /// Subtitle
                    AppText(
                      text: AppLocalizations.of(context)!
                          .resetPasswordDescription,
                      textAlign: TextAlign.start,
                      color: theme.secondaryText,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w300,
                    ),

                    40.hb,

                    /// Email Field
                    Form(
                      key: _formKey,
                      child: EmailInputField(
                        hintText: AppLocalizations.of(context)!.email,
                        controller: _emailController,
                      ),
                    ),
                  ],
                ),
              ),

              /// ===== Bottom Content =====
              Column(
                children: [
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: theme.alternate,
                  ),
                  20.hb,
                  AppFilledButton(
                    text: AppLocalizations.of(context)!.continueText,
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        sendResetPasswordLink();
                      }
                    },
                  ),
                  40.hb,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
