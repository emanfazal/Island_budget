import 'package:flutter/material.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/l10n/app_localizations.dart';

class EmailInputField extends StatelessWidget {
  const EmailInputField({
    required this.hintText,
    this.onChanged,
    this.controller,
    this.validator,
    this.enabled = true,
    this.enabledBorderColor,
    this.focusedBorderColor,
    this.prefixIcon,
    this.suffixIcon,
    this.readOnly = false,
    this.showEditIcon = false,
    super.key,
  });

  final void Function(String?)? onChanged;
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool enabled;
  final Color? enabledBorderColor;
  final Color? focusedBorderColor;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool? readOnly;
  final bool showEditIcon;

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      prefixIcon: prefixIcon,
      readOnly: readOnly,
      suffixIcon: suffixIcon,
      showEditIcon: showEditIcon,
      hintText: hintText,
      controller: controller,
      enabled: enabled,
      keyboardType: TextInputType.emailAddress,
      validator: validator ??
          (v) {
            if (v?.isEmpty ?? false) {
              return AppLocalizations.of(context)!.emailRequired;
            }

            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(v!)) {
              return AppLocalizations.of(context)!.invalidEmail;
            }

            return null;
          },
      onChanged: onChanged,
    );
  }
}
