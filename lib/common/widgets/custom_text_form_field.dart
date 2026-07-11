import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    required this.keyboardType,
    this.validator,
    super.key,
    this.title,
    this.hintText,
    this.obscureText = false,
    this.suffixIcon,
    this.focusNode,
    this.onSaved,
    this.onEditingComplete,
    this.controller,
    this.autofocus = false,
    this.enabled = true,
    this.onChanged,
    this.prefixIcon,
    this.onTap,
    this.minLine = 1,
    this.maxLines = 1,
    this.radius,
    this.inputFormatters,
    this.fillColor,
    this.textInputAction = TextInputAction.next,
    this.readOnly,
    this.textColor,
    this.width,
    this.suffixIconMaxHeight,
    this.showEditIcon = false,
    this.textCapitalization = TextCapitalization.none,
  });

  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final String? title;
  final String? hintText;
  final double? width;
  final bool obscureText;
  final TextInputType keyboardType;
  final FocusNode? focusNode;
  final Color? fillColor;
  final TextInputAction textInputAction;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;
  final List<TextInputFormatter>? inputFormatters;
  final void Function()? onEditingComplete;
  final VoidCallback? onTap;
  final void Function(String?)? onChanged;
  final TextEditingController? controller;
  final bool autofocus;
  final bool enabled;
  final int maxLines;
  final int minLine;
  final double? radius;
  final bool? readOnly;
  final Color? textColor;
  final double? suffixIconMaxHeight;
  final bool showEditIcon;
  final TextCapitalization textCapitalization;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool readOnly = false;

  void onTapEdit() {
    setState(() {
      readOnly = !readOnly;
    });
  }

  @override
  void initState() {
    super.initState();
    readOnly = widget.showEditIcon;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widget.title != null
              ? Padding(
            padding: EdgeInsets.only(bottom: 5.h),
            child: AppText(
              text: widget.title!,
              color: theme.primaryText,
              fontSize: 14.sp,
            ),
          )
              : const SizedBox(),

          SizedBox(
            width: widget.width ?? 366.w,
            child: TextFormField(
              onTapOutside: (_) => FocusScope.of(context).unfocus(),
              textCapitalization: widget.textCapitalization,
              onTap: widget.onTap,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              onChanged: widget.onChanged,
              autofocus: widget.autofocus,
              enabled: widget.enabled,
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              obscureText: widget.obscureText,
              maxLines: widget.maxLines,
              minLines: widget.minLine,
              validator: widget.validator,
              readOnly: widget.readOnly ?? readOnly,
              onSaved: widget.onSaved,
              onEditingComplete: widget.onEditingComplete,
              textInputAction: widget.textInputAction,
              inputFormatters: widget.inputFormatters,
              obscuringCharacter: '●',
              focusNode: widget.focusNode,
              style: TextStyle(
                color: widget.textColor ?? theme.primaryText,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
              cursorColor: theme.primaryText,
              cursorHeight: 20.sp,
              decoration: InputDecoration(
                prefixIcon: widget.prefixIcon,
                hintText: widget.hintText,
                hintStyle: TextStyle(
                  color: theme.secondaryText, // Make the hint text visible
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
                suffixIconConstraints:
                BoxConstraints(maxHeight: widget.suffixIconMaxHeight ?? 24.r),
                prefixIconConstraints: BoxConstraints(maxHeight: 24.r),

                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: theme.secondaryBackground, // Normal border color
                    width: 1.2,
                  ),
                  borderRadius: BorderRadius.circular((widget.radius ?? 10).r),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: theme.primary, // Set the focused border color
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular((widget.radius ?? 10).r),
                ),

                disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular((widget.radius ?? 10).r),
                ),

                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: theme.error, width: 0.8),
                  borderRadius: BorderRadius.circular((widget.radius ?? 10).r),
                ),

                contentPadding: EdgeInsets.fromLTRB(13.w, 14.h, 13.w, 14.h),

                suffixIcon: (widget.showEditIcon && readOnly)
                    ? GestureDetector(
                  onTap: onTapEdit,
                  child: Padding(
                    padding: EdgeInsets.only(right: 8.w),
                    child: Icon(
                      Icons.edit_outlined,
                      size: 20.sp,
                      color: theme.secondaryText,
                    ),
                  ),
                )
                    : widget.suffixIcon,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
