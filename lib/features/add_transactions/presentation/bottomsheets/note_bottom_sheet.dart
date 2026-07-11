import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class NoteBottomSheet extends StatefulWidget {
  final String? note;

  /// Callback to return the note when submitted
  final void Function(String)? onNoteSaved;

  const NoteBottomSheet({super.key, this.onNoteSaved, this.note});

  @override
  State<NoteBottomSheet> createState() => _NoteBottomSheetState();
}

class _NoteBottomSheetState extends State<NoteBottomSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _noteController.text = widget.note ?? '';
    });
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      final note = _noteController.text;

      // Call the callback function if provided
      if (widget.onNoteSaved != null) {
        widget.onNoteSaved!(note);
      }

      GoRouter.of(context).pop(); // Close the bottom sheet
    }
  }

  String? _noteValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppLocalizations.of(context)!.pleaseEnterNote;
    }

    if (value.trim().length < 2) {
      return AppLocalizations.of(context)!.noteMinLength;
    }

    if (value.trim().length > 500) {
      return AppLocalizations.of(context)!.noteMaxLength;
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    final screenHeight = MediaQuery.of(context).size.height;
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 100),
      padding: EdgeInsets.only(bottom: keyboardHeight),
      child: Material(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.r),
          topRight: Radius.circular(12.r),
        ),
        color: theme.secondaryBackground,
        child: SafeArea(
          top: false,
          child: Container(
            height: keyboardHeight > 0
                ? screenHeight * 0.7 // Expand when keyboard is open
                : screenHeight * 0.4, // Normal height when keyboard is closed
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Title and Close button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        text: AppLocalizations.of(context)!.addNote,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.primaryText,
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.close,
                          size: 24.sp,
                          color: theme.secondaryText,
                        ),
                        onPressed: () => GoRouter.of(context).pop(),
                      ),
                    ],
                  ),

                  20.hb,

                  // Note TextField with Form
                  Form(
                    key: _formKey,
                    child: CustomTextFormField(
                      keyboardType: TextInputType.multiline,
                      controller: _noteController,
                      textInputAction: TextInputAction.done,
                      validator: _noteValidator,
                      hintText: AppLocalizations.of(context)!.notePlaceholder,
                      title: AppLocalizations.of(context)!.note,
                      maxLines: 4,
                    ),
                  ),

                  20.hb,

                  // Submit Button
                  AppFilledButton(
                    text: AppLocalizations.of(context)!.saveNote,
                    onTap: _onSubmit,
                  ),

                  8.hb, // Extra bottom padding
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
