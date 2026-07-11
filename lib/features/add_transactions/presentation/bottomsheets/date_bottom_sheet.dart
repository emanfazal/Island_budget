import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class DateSelectorBottomSheet extends StatefulWidget {
  final DateTime? initialDate;
  final ValueChanged<DateTime>? onDateSelected; // Added function

  const DateSelectorBottomSheet({
    required this.onDateSelected, // added
    super.key,
    this.initialDate,
  });

  @override
  State<DateSelectorBottomSheet> createState() =>
      _DateSelectorBottomSheetState();
}

class _DateSelectorBottomSheetState extends State<DateSelectorBottomSheet> {
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate ?? DateTime.now();
  }

  Future<void> _showDatePicker() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Provider.of<ThemeProvider>(context, listen: false)
                  .colors
                  .primary,
              onPrimary: Provider.of<ThemeProvider>(context, listen: false)
                  .colors
                  .primaryText,
              surface: Provider.of<ThemeProvider>(context, listen: false)
                  .colors
                  .secondaryBackground,
              onSurface: Provider.of<ThemeProvider>(context, listen: false)
                  .colors
                  .primaryText,
            ),
            dialogTheme: DialogThemeData(
                backgroundColor:
                    Provider.of<ThemeProvider>(context, listen: false)
                        .colors
                        .secondaryBackground),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _onSubmit() {
    if (_selectedDate != null) {
      // Call the function if provided
      if (widget.onDateSelected != null) {
        widget.onDateSelected!(_selectedDate!);
      }

      final provider =
          Provider.of<AddTransactionProvider>(context, listen: false);
      provider.selectDate(_selectedDate!);
      GoRouter.of(context).pop();
    }
  }

  String _formatDate(DateTime date) {
    return '${_getMonthName(date.month)} ${date.day}, ${date.year}';
  }

  String _getMonthName(int month) {
    switch (month) {
      case 1:
        return AppLocalizations.of(context)!.january;
      case 2:
        return AppLocalizations.of(context)!.february;
      case 3:
        return AppLocalizations.of(context)!.march;
      case 4:
        return AppLocalizations.of(context)!.april;
      case 5:
        return AppLocalizations.of(context)!.may;
      case 6:
        return AppLocalizations.of(context)!.june;
      case 7:
        return AppLocalizations.of(context)!.july;
      case 8:
        return AppLocalizations.of(context)!.august;
      case 9:
        return AppLocalizations.of(context)!.september;
      case 10:
        return AppLocalizations.of(context)!.october;
      case 11:
        return AppLocalizations.of(context)!.november;
      case 12:
        return AppLocalizations.of(context)!.december;
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    return Container(
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.r),
          topRight: Radius.circular(12.r),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag handle
              Container(
                width: 50.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: theme.alternate,
                  borderRadius: BorderRadius.circular(50.r),
                ),
              ),

              16.hb,

              // Title and Close button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    text: AppLocalizations.of(context)!.selectDate,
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

              // Selected Date Display
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: theme.primaryBackground,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.all(16.r),
                child: Column(
                  children: [
                    AppText(
                      text: AppLocalizations.of(context)!.selectedDate,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: theme.secondaryText,
                    ),
                    8.hb,
                    AppText(
                      text: _selectedDate != null
                          ? _formatDate(_selectedDate!)
                          : AppLocalizations.of(context)!.noDateSelected,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryText,
                    ),
                  ],
                ),
              ),

              20.hb,

              // Date Picker Button
              AppFilledButton(
                text: AppLocalizations.of(context)!.chooseDate,
                onTap: _showDatePicker,
              ),

              20.hb,

              // Set Date Button
              AppFilledButton(
                text: AppLocalizations.of(context)!.setDate,
                onTap: _onSubmit,
              ),

              8.hb, // Extra bottom padding
            ],
          ),
        ),
      ),
    );
  }
}
