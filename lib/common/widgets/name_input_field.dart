import 'package:flutter/material.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/l10n/app_localizations.dart';

class NameInputField extends StatelessWidget {
  const NameInputField({
    required this.hintText,
    this.onChanged,
    this.controller,
    this.validator,
    this.suffixIcon,
    this.prefixIcon,
    this.readOnly = false,
    super.key,
  });

  final void Function(String?)? onChanged;
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final Widget? prefixIcon;

  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      suffixIcon: suffixIcon,
      hintText: hintText,
      readOnly: readOnly,
      prefixIcon: prefixIcon,
      controller: controller,
      keyboardType: TextInputType.name,
      validator: validator ??
          (value) {
            final RegExp nameRegExp = RegExp(r'^[a-zA-Z\- ]+$');

            if (value?.isEmpty ?? true) {
              return AppLocalizations.of(context)!.nameRequired;
            }
            if (value!.length > 15) {
              return AppLocalizations.of(context)!.nameInvalidCharacters;
            }
            if (!nameRegExp.hasMatch(value)) {
              return AppLocalizations.of(context)!.nameInvalidCharacters;
            }
            if (value.contains(RegExp(r'\s{2,}'))) {
              return AppLocalizations.of(context)!.nameSingleSpace;
            }

            return null;
          },
      onChanged: onChanged,
    );
  }
}
