import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/profile/presentation/providers/language_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:tabler_icons/tabler_icons.dart';

class PhoneInputField extends StatefulWidget {
  const PhoneInputField({
    required this.keyboardType,
    required this.initialCountryCode,
    required this.onCountryChanged,
    super.key,
    this.controller,
    this.phoneValidator,
    this.hintText,
    this.fillColor,
    this.radius = 10,
    this.textColor,
    this.width,
    this.enabled = true,
    this.onChanged,
    this.autofocus = false,
    this.showDropdownIcon = false,
    this.locale,
    this.contentPadding,
    this.sufixIcon,
    this.readOnly = false,
    this.textInputAction = TextInputAction.next,
  });

  final String initialCountryCode;
  final TextInputType keyboardType;
  final TextEditingController? controller;
  final String? Function(PhoneNumber?)? phoneValidator;
  final void Function(String)? onChanged;
  final void Function(Country)? onCountryChanged;
  final String? hintText;
  final Color? fillColor;
  final double radius;
  final Color? textColor;
  final double? width;
  final bool enabled;
  final bool autofocus;
  final bool showDropdownIcon;
  final String? locale;
  final EdgeInsetsGeometry? contentPadding;
  final Widget? sufixIcon;
  final bool readOnly;
  final TextInputAction textInputAction;

  @override
  State<PhoneInputField> createState() => _PhoneInputFieldState();
}

class _PhoneInputFieldState extends State<PhoneInputField> {
  late Country selectedCountry;

  @override
  void initState() {
    super.initState();
    selectedCountry = countries.firstWhere(
      (c) => c.code == widget.initialCountryCode,
      orElse: () => countries.first,
    );
  }

  void _onCountryChanged(Country country) {
    setState(() => selectedCountry = country);
    widget.onCountryChanged!(country);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final langCode =
        context.watch<LanguageProvider>().locale?.languageCode ?? "en";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.hintText != null)
          Padding(
            padding: EdgeInsets.only(bottom: 5.h),
            child: AppText(
              text: widget.hintText!,
              color: theme.primaryText,
              fontSize: 14.sp,
            ),
          ),
        Container(
          width: widget.width ?? 366.w,
          constraints: BoxConstraints(minHeight: 50.h),
          // ✅ Wrap with Theme to fix search field text color in dark mode
          child: Theme(
            data: Theme.of(context).copyWith(
              textTheme: Theme.of(context).textTheme.copyWith(
                    displaySmall: TextStyle(
                      color: theme.primaryText,
                      fontSize: 14.sp,
                    ),
                    displayLarge: TextStyle(
                      color: theme.primaryText,
                      fontSize: 14.sp,
                    ),
                    displayMedium: TextStyle(
                      color: theme.primaryText,
                      fontSize: 14.sp,
                    ),
                    bodyLarge: TextStyle(
                      color: theme.primaryText,
                      fontSize: 14.sp,
                    ),
                    bodyMedium: TextStyle(
                      color: theme.primaryText,
                      fontSize: 14.sp,
                    ),
                    bodySmall: TextStyle(
                      color: theme.primaryText,
                      fontSize: 14.sp,
                    ),
                  ),
              inputDecorationTheme: InputDecorationTheme(
                hintStyle: TextStyle(
                  color: theme.secondaryText,
                  fontSize: 14.sp,
                ),
              ),
            ),
            child: IntlPhoneField(
              readOnly: widget.readOnly,
              languageCode: langCode,
              autofocus: widget.autofocus,
              enabled: widget.enabled,
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              textInputAction: widget.textInputAction,
              initialCountryCode: widget.initialCountryCode,
              showDropdownIcon: widget.showDropdownIcon,
              disableLengthCheck: true,

              flagsButtonPadding: EdgeInsets.only(left: 12.w),
              dropdownIcon: Icon(
                TablerIcons.chevron_down,
                color: theme.primaryText,
                size: 20.sp,
              ),

              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(selectedCountry.maxLength),
              ],

              /// ✅ Country-aware validation with added empty check
              validator: (phone) {
                // If custom validator provided, use it first
                if (widget.phoneValidator != null) {
                  final result = widget.phoneValidator!(phone);
                  if (result != null) return result;
                }

                final rawNumber = phone?.number ?? "";

                // ✅ New: check for empty input
                if (rawNumber.trim().isEmpty) {
                  return AppLocalizations.of(context)!.phoneNumberRequired;
                }

                // Normal validation continues
                final country = countries.firstWhere(
                  (c) => c.code == phone?.countryISOCode,
                  orElse: () => countries.first,
                );

                final digits = rawNumber.replaceAll(RegExp(r'\D'), '');

                if (digits.length < country.minLength ||
                    digits.length > country.maxLength) {
                  return AppLocalizations.of(context)!.invalidPhoneNumber;
                }

                return null;
              },

              onChanged: (phone) =>
                  widget.onChanged?.call(phone.completeNumber),
              onCountryChanged: _onCountryChanged,

              style: TextStyle(
                color: widget.textColor ?? theme.primaryText,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
              cursorColor: theme.primaryText,
              cursorHeight: 20.sp,

              dropdownTextStyle: TextStyle(
                color: theme.primaryText,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),

              // ignore: deprecated_member_use
              searchText: AppLocalizations.of(context)!.searchCountry,

              decoration: InputDecoration(
                counterText: "",
                suffix: widget.sufixIcon,
                hintText: widget.hintText,
                hintStyle: TextStyle(
                  color: theme.secondaryText,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
                errorStyle: TextStyle(
                  fontSize: 12.sp,
                  color: theme.error,
                ),
                errorMaxLines: 2,
                filled: true,
                fillColor: widget.fillColor ?? theme.primaryBackground,
                isDense: true,
                contentPadding: widget.contentPadding ??
                    EdgeInsets.fromLTRB(13.w, 14.h, 13.w, 14.h),
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(widget.radius.r),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(widget.radius.r),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(widget.radius.r),
                ),
                disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(widget.radius.r),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: theme.error, width: 0.8),
                  borderRadius: BorderRadius.circular(widget.radius.r),
                ),
              ),

              pickerDialogStyle: PickerDialogStyle(
                backgroundColor: theme.secondaryBackground,
                countryCodeStyle: TextStyle(
                  color: theme.primaryText,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
                countryNameStyle: TextStyle(
                  color: theme.primaryText,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
                listTileDivider: Divider(
                  color: theme.primaryBackground,
                  height: 1.h,
                ),
                searchFieldInputDecoration: InputDecoration(
                  hintText: AppLocalizations.of(context)!.searchCountry,
                  hintStyle: TextStyle(
                    color: theme.secondaryText,
                    fontSize: 14.sp,
                  ),
                  filled: true,
                  fillColor: theme.primaryBackground,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 12.h,
                  ),
                ),
                padding: EdgeInsets.all(16.r),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
