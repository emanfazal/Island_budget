import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class CustomDropdownFormField<T> extends StatelessWidget {
  const CustomDropdownFormField({
    required this.labelText,
    required this.items,
    required this.onChanged,
    super.key,
    this.value,
    this.validator,
    this.hintText,
    this.radius,
    this.enabled = true,
    this.labelColor,
    this.textColor,
    this.fillColor,
    this.focusedBorderColor,
    this.enabledBorderColor,
    this.width,
    this.textInputAction = TextInputAction.next,
    this.showEditIcon = false,
  });

  final String labelText;
  final String? hintText;
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final void Function(T?)? onChanged;
  final String? Function(T?)? validator;
  final double? radius;
  final bool enabled;
  final Color? labelColor;
  final Color? textColor;
  final Color? fillColor;
  final Color? enabledBorderColor;
  final Color? focusedBorderColor;
  final double? width;
  final TextInputAction textInputAction;
  final bool showEditIcon;

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        labelText.isNotEmpty
            ? Padding(
                padding: EdgeInsets.only(bottom: 5.h),
                child: Text(
                  labelText,
                  style: TextStyle(
                    color: theme.primaryText,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              )
            : const SizedBox(),
        Container(
          width: width ?? 366.w,
          constraints: BoxConstraints(minHeight: 50.h),
          child: DropdownButtonFormField2<T>(
            value: value == "" ? null : value,
            items: items,
            onChanged: enabled ? onChanged : null,
            validator: validator,
            style: TextStyle(
              fontSize: 14.sp,
              color: textColor ?? theme.primaryText,
              fontWeight: FontWeight.w400,
            ),
            dropdownStyleData: DropdownStyleData(
              elevation: 0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular((radius ?? 10).r),
                color: theme.primaryBackground, // Use theme color
              ),
              maxHeight: 200.h,
            ),
            iconStyleData: IconStyleData(
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: theme.secondaryText,
                size: 20.sp,
              ),
            ),
            buttonStyleData: ButtonStyleData(
              height: 50.h,
              padding: EdgeInsets.only(right: 8.w, left: 13.w),
            ),
            menuItemStyleData: MenuItemStyleData(
              height: 40.h,
              padding: EdgeInsets.symmetric(horizontal: 13.w),
            ),
            decoration: InputDecoration(
              hintText: hintText,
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
              fillColor: fillColor ?? theme.primaryBackground,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular((radius ?? 10).r),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular((radius ?? 10).r),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular((radius ?? 10).r),
              ),
              disabledBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular((radius ?? 10).r),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: theme.error, width: 0.8),
                borderRadius: BorderRadius.circular((radius ?? 10).r),
              ),
              isDense: true,
              contentPadding: EdgeInsets.fromLTRB(13.w, 14.h, 13.w, 14.h),
              suffixIcon: showEditIcon
                  ? Padding(
                      padding: EdgeInsets.only(right: 8.w),
                      child: Icon(
                        Icons.edit_outlined,
                        size: 20.sp,
                        color: theme.secondaryText,
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}
