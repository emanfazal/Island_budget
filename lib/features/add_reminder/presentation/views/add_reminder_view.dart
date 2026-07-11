import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_reminder/domain/model/reminder_model.dart';
import 'package:spender/features/add_reminder/presentation/providers/add_reminder_provider.dart';
import 'package:spender/features/add_reminder/presentation/widgets/reminder_type_row_widget.dart';
import 'package:spender/features/add_transactions/presentation/bottomsheets/amount_bottom_sheet.dart';
import 'package:spender/features/add_transactions/presentation/bottomsheets/date_bottom_sheet.dart';
import 'package:spender/features/add_transactions/presentation/bottomsheets/name_of_reminder_bottom_sheet.dart';
import 'package:spender/features/add_transactions/presentation/bottomsheets/select_category_bottom_sheet.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/toast/toast.dart';

class AddReminderView extends StatefulWidget {
  final ReminderModel? reminder;
  const AddReminderView({super.key, this.reminder});

  @override
  State<AddReminderView> createState() => _AddReminderViewState();
}

class _AddReminderViewState extends State<AddReminderView> {
  int? counter;
  @override
  void initState() {
    super.initState();
    final provider = Provider.of<AddReminderProvider>(context, listen: false);
    if (widget.reminder != null) {
      provider.setValues(widget.reminder!);
    }
  }

  Future<void> addReminder() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loadingWithText(context, AppLocalizations.of(context)!.addingReminder);
      final provider = Provider.of<AddReminderProvider>(context, listen: false);

      if (provider.amount == 0.0) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseEnterAmount,
            color: theme.error);
        return;
      }
      if (provider.selectedCategory == null) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseSelectCategory,
            color: theme.error);
        return;
      }
      if (provider.nameOfReminder == null ||
          provider.nameOfReminder!.trim().isEmpty) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseEnterReminderName,
            color: theme.error);
        return;
      }

      if (provider.selectedDate == null) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseSelectDate,
            color: theme.error);
        return;
      }

      await provider.addReminder(context);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.reminderAddedSuccessfully,
          color: theme.success);
      if (!mounted) return;
      GoRouter.of(context).pop();
    } on MessageException catch (e) {
      if (!mounted) return;
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
  }

  Future<void> updateReminder() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loadingWithText(context, AppLocalizations.of(context)!.updatingReminder);
      final provider = Provider.of<AddReminderProvider>(context, listen: false);

      if (provider.amount == 0.0) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseEnterAmount,
            color: theme.error);
        return;
      }
      if (provider.selectedCategory == null) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseSelectCategory,
            color: theme.error);
        return;
      }
      if (provider.nameOfReminder == null ||
          provider.nameOfReminder!.trim().isEmpty) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseEnterReminderName,
            color: theme.error);
        return;
      }

      if (provider.selectedDate == null) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseSelectDate,
            color: theme.error);
        return;
      }
      final updatedReminder = ReminderModel(
        id: widget.reminder!.id,
        userId: widget.reminder!.userId,
        transactionType: provider.seletcedTrabsactionType,
        transactionId: widget.reminder!.transactionId,
        amount: provider.amount,
        category: provider.selectedCategory!,
        nameOfReminder: provider.nameOfReminder!,
        date: Timestamp.fromDate(provider.selectedDate!),
        createdAt: widget.reminder!.createdAt,
      );

      await provider.updateReminder(context: context, value: updatedReminder);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.reminderUpdatedSuccessfully,
          color: theme.success);
      if (!mounted) return;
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
    final theme = Provider.of<ThemeProvider>(context).colors;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: theme.primaryBackground,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          leading: Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: theme.primaryText,
                size: 22.r,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
          title: AppText(
            text: AppLocalizations.of(context)!.addReminder,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: theme.primaryText,
          ),
          centerTitle: true,
          elevation: 0,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                children: [
                  // Choice Chips Section
                  ReminderTypeRowWidget(),
                  16.hb,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Column(
                      children: [
                        // Category Selector
                        Consumer<AddReminderProvider>(
                          builder: (context, provider, child) =>
                              _buildOptionCard(
                            theme: theme,
                            icon: Icons.category,
                            subtitle:
                                "${provider.selectedCategory?.group.name.toUpperCase() ?? ""}${provider.selectedCategory == null ? "" : ","} ${provider.selectedCategory?.title() ?? "select category"}",
                            title: AppLocalizations.of(context)!.selectCategory,
                            onTap: () {
                              showModalBottomSheet<void>(
                                  backgroundColor: theme.secondaryBackground,
                                  context: context,
                                  builder: (context) =>
                                      SelectCategoryBottomSheet(
                                        onCategorySelected: (category) {
                                          provider.selectCategory(category);
                                        },
                                      ));
                            },
                          ),
                        ),
                        10.hb,
                        // Amount Input
                        _buildAmountInput(theme, context),
                        10.hb,
                        // Write Note
                        Consumer<AddReminderProvider>(
                          builder: (context, provider, child) =>
                              _buildOptionCard(
                            theme: theme,
                            icon: Icons.edit_note,
                            title:
                                AppLocalizations.of(context)!.reminderNameHint,
                            subtitle: provider.nameOfReminder ??
                                AppLocalizations.of(context)!.writeName,
                            onTap: () {
                              showModalBottomSheet<void>(
                                  backgroundColor: theme.secondaryBackground,
                                  context: context,
                                  builder: (context) =>
                                      NameOfReminderBottomSheet(
                                        onReminderNameSelected: (name) {
                                          provider.setNameOfReminder(name);
                                        },
                                      ));
                            },
                          ),
                        ),
                        10.hb,
                        // Set Date
                        Consumer<AddReminderProvider>(
                          builder: (context, provider, child) =>
                              _buildOptionCard(
                            theme: theme,
                            icon: Icons.calendar_today,
                            title: AppLocalizations.of(context)!.setDate,
                            subtitle: provider.selectedDate != null
                                ? DateFormat('dd-MM-yyyy')
                                    .format(provider.selectedDate!)
                                : AppLocalizations.of(context)!.selectDate,
                            onTap: () async {
                              await showModalBottomSheet<DateTime>(
                                context: context,
                                backgroundColor: Colors.transparent,
                                isScrollControlled: true,
                                builder: (context) => DateSelectorBottomSheet(
                                  initialDate:
                                      provider.selectedDate ?? DateTime.now(),
                                  onDateSelected: (date) {
                                    provider.selectDate(date);
                                  },
                                ),
                              );
                            },
                          ),
                        ),

                        10.hb,
                        // Camera/Gallery Buttons
                        // _buildMediaButtons(theme),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 1.sw,
              height: 86.h,
              decoration: BoxDecoration(
                color: theme.secondaryBackground,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12.r),
                  topRight: Radius.circular(12.r),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(14.r),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: AppFilledButton(
                            text: widget.reminder != null
                                ? AppLocalizations.of(context)!.update
                                : AppLocalizations.of(context)!.addReminder,
                            onTap: () {
                              widget.reminder != null
                                  ? updateReminder()
                                  : addReminder();
                            })),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountInput(ThemeColors theme, BuildContext context) {
    return Consumer<AddReminderProvider>(
      builder: (context, provider, child) => GestureDetector(
        onTap: () {
          showModalBottomSheet<void>(
              backgroundColor: theme.secondaryBackground,
              context: context,
              builder: (context) => AmountBottomSheet(
                    onAmountSelected: (amount) {
                      provider.setAmount(amount);
                    },
                    amount: provider.amount.toString(),
                  ));
        },
        child: Container(
          width: double.infinity,
          height: 62.h,
          decoration: BoxDecoration(
            color: theme.secondaryBackground,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  text: AppLocalizations.of(context)!.enterAmount,
                  fontSize: 13.sp,
                  color: theme.secondaryText,
                ),
                AppText(
                  text: '\$${provider.amount}',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: theme.secondaryText,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOptionCard({
    required ThemeColors theme,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 1.sw,
        height: 62.h,
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        icon,
                        color: theme.secondaryText,
                        size: 18.r,
                      ),
                      12.wb,
                      AppText(
                        text: title,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: theme.secondaryText,
                    size: 20.r,
                  ),
                ],
              ),
              5.hb,
              AppText(
                text: subtitle,
                fontSize: 13.sp,
                color: theme.secondaryText,
              )
            ],
          ),
        ),
      ),
    );
  }
}
