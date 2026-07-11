import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class PasswordInputField extends StatefulWidget {
  const PasswordInputField({
    required this.hintText,
    this.onChanged,
    this.controller,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.showEditIcon = false,
    super.key,
  });

  final void Function(String?)? onChanged;
  final String? Function(String?)? validator;
  final String hintText;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool showEditIcon;

  @override
  State<PasswordInputField> createState() => _PasswordInputFieldState();
}

class _PasswordInputFieldState extends State<PasswordInputField> {
  bool obscureText = true;

  void onTapIcon() {
    setState(() {
      obscureText = !obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return CustomTextFormField(
      controller: widget.controller,
      showEditIcon: widget.showEditIcon,
      hintText: widget.hintText,
      keyboardType: TextInputType.text,
      obscureText: obscureText,
      validator: widget.validator ??
          (v) {
            if (v?.isEmpty ?? true) {
              return AppLocalizations.of(context)!.passwordRequired;
            }
            if (v!.length < 8) {
              return AppLocalizations.of(context)!.passwordTooShort;
            }
            return null;
          },
      onChanged: widget.onChanged,
      prefixIcon: widget.prefixIcon,
      suffixIcon: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: InkWell(
          onTap: onTapIcon,
          child: Icon(
            obscureText
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            size: 18.r,
            color: theme.primaryText,
          ),
        ),
      ),
    );
  }
}
