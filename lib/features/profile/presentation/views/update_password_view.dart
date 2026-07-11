import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/password_input_field.dart';
import 'package:spender/features/profile/presentation/providers/profile_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/toast/toast.dart';

class UpdatePasswordView extends StatefulWidget {
  const UpdatePasswordView({super.key});

  @override
  State<UpdatePasswordView> createState() => _UpdatePasswordViewState();
}

class _UpdatePasswordViewState extends State<UpdatePasswordView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    super.dispose();
  }

  Future<void> _changePassword() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loadingWithText(
        context,
        AppLocalizations.of(context)!.changingPassword,
      );

      final profileProvider =
          Provider.of<ProfileProvider>(context, listen: false);

      await profileProvider.updatePassword(
        context: context,
        password: _currentPasswordController.text,
        newPassword: _newPasswordController.text,
      );

      if (!mounted) return;

      // Show success message
      showToast(
        msg: AppLocalizations.of(context)!.passwordUpdatedSuccessfully,
        color: theme.success,
      );

      // Navigate back on success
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
    final theme = context.read<ThemeProvider>().colors;

    return Scaffold(
      backgroundColor: theme.secondaryBackground,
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
          text: AppLocalizations.of(context)!.changePassword,
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        actions: [],
        centerTitle: false,
        elevation: 0.0,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              20.hb,
              AppText(
                text: AppLocalizations.of(context)!.updatePassword,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: theme.secondaryText,
              ),
              32.hb,
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Current Password Field
                        PasswordInputField(
                          hintText:
                              AppLocalizations.of(context)!.currentPassword,
                          controller: _currentPasswordController,
                        ),
                        20.hb,

                        // New Password Field
                        PasswordInputField(
                          hintText: AppLocalizations.of(context)!.newPassword,
                          controller: _newPasswordController,
                        ),
                        10.hb,

                        32.hb,

                        // Change Password Button
                        AppFilledButton(
                          text: AppLocalizations.of(context)!.changePassword,
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              _changePassword();
                            }
                          },
                        ),
                        20.hb,

                        // Optional: Forgot Password Link
                        Center(
                          child: TextButton(
                            onPressed: () {
                              // Navigate to forgot password screen
                              // context.push('/forgot-password');
                            },
                            child: AppText(
                              text:
                                  AppLocalizations.of(context)!.forgotPassword,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: theme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
