import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class AmountBottomSheet extends StatefulWidget {
  final String? amount;
  final void Function(double)? onAmountSelected;

  const AmountBottomSheet({super.key, this.onAmountSelected, this.amount});

  @override
  State<AmountBottomSheet> createState() => _AmountBottomSheetSate();
}

class _AmountBottomSheetSate extends State<AmountBottomSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _amountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _amountController.text = widget.amount ?? '';
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      final note = _amountController.text;
      // Call the callback function if provided
      if (widget.onAmountSelected != null) {
        widget.onAmountSelected!(double.parse(note));
      }
      GoRouter.of(context).pop(); // Close the bottom sheet
    }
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
                        text: AppLocalizations.of(context)!.addAmount,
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
                      keyboardType:
                          TextInputType.numberWithOptions(decimal: true),
                      controller: _amountController,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*\.?\d{0,2}')),
                      ],
                      textInputAction: TextInputAction.done,
                      validator: (value) {
                        if (value?.trim() == null || value!.isEmpty) {
                          return AppLocalizations.of(context)!.enterAmount;
                        }
                        return null;
                      },
                      hintText: '0.00',
                      title: AppLocalizations.of(context)!.amount,
                      prefixIcon: AppText(
                        text: " \$",
                        fontSize: 16.sp,
                      ),
                    ),
                  ),

                  20.hb,

                  // Submit Button
                  AppFilledButton(
                    text: AppLocalizations.of(context)!.saveAmount,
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
