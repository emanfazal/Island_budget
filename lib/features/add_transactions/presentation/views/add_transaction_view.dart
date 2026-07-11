import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/add_transactions/presentation/widgets/transaction_account_selection_widget.dart';
import 'package:spender/features/add_transactions/presentation/widgets/transaction_amount_widget.dart';
import 'package:spender/features/add_transactions/presentation/widgets/transaction_category_selection_widget.dart';
import 'package:spender/features/add_transactions/presentation/widgets/transaction_date_selection_widget.dart';
import 'package:spender/features/add_transactions/presentation/widgets/transaction_note_widget.dart';
import 'package:spender/features/add_transactions/presentation/widgets/transaction_reoccur_option_widget.dart';
import 'package:spender/features/add_transactions/presentation/widgets/transaction_type_row_widget.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/toast/toast.dart';

class AddTransactionView extends StatefulWidget {
  final TransactionModel? transaction;
  const AddTransactionView({super.key, this.transaction});

  @override
  State<AddTransactionView> createState() => _AddTransactionViewState();
}

class _AddTransactionViewState extends State<AddTransactionView> {
  int? counter;
  @override
  void initState() {
    super.initState();
    final provider =
        Provider.of<AddTransactionProvider>(context, listen: false);
    final addAccountProvider =
        Provider.of<AddAccountProvider>(context, listen: false);
    Future.delayed(const Duration(milliseconds: 100), () {
      if (!mounted) return;
      widget.transaction != null
          ? provider.setValues(
              context: context, transaction: widget.transaction!)
          : provider.selectAccount(addAccountProvider.accounts.first);
    });
  }

  Future<void> addTransaction() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loadingWithText(context, AppLocalizations.of(context)!.addingTransaction);
      final provider =
          Provider.of<AddTransactionProvider>(context, listen: false);
      if (provider.selectedAccount == null) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseSelectAccount,
            color: theme.error);
        return;
      }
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
      if (provider.note == null || provider.note!.trim().isEmpty) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseEnterNote,
            color: theme.error);
        return;
      }

      if (provider.selectedDate == null) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseSelectDate,
            color: theme.error);
        return;
      }

      // if (provider.selectedReminder == null) {
      //   showToast(msg: "Please select a time", color: theme.error);
      //   return;
      // }
      await provider.addTransaction(context);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.transactionAddedSuccessfully,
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

  Future<void> updateTransaction() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loadingWithText(
          context, AppLocalizations.of(context)!.updatingTransaction);
      final provider =
          Provider.of<AddTransactionProvider>(context, listen: false);
      if (provider.selectedAccount == null) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseSelectAccount,
            color: theme.error);
        return;
      }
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
      if (provider.note == null || provider.note!.trim().isEmpty) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseEnterNote,
            color: theme.error);
        return;
      }

      if (provider.selectedDate == null) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseSelectDate,
            color: theme.error);
        return;
      }

      await provider.updateTransaction(
          context: context, transactionId: widget.transaction!.id!);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.transactionUpdatedSuccessfully,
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
            text: AppLocalizations.of(context)!.addTransaction,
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
                  TransactionTypeRowWidget(),
                  16.hb,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Column(
                      children: [
                        // Wallet Card
                        TransactionAccountSelectionWidget(),
                        10.hb,
                        // Amount Input
                        TransactionAmountWidget(),
                        10.hb,
                        // Category Selector
                        TransactionCategorySelectionWidget(),
                        10.hb,
                        // Write Note
                        TransactionNoteWidget(),
                        10.hb,
                        // Set Date
                        TransactionDateSelectionWidget(),
                        10.hb,
                        // Set Reminder
                        // TransactionReminderSelectionWidget(),
                        // 10.hb,
                        TransactionReoccurOptionWidget(),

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
                  spacing: 10.w,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: AppFilledButton(
                          text: widget.transaction == null
                              ? AppLocalizations.of(context)!.addTransaction
                              : AppLocalizations.of(context)!.updateTransaction,
                          onTap: () {
                            widget.transaction == null
                                ? addTransaction()
                                : updateTransaction();
                          }),
                    ),
                    Expanded(
                      child: Consumer<AddTransactionProvider>(
                        builder: (context, value, child) => AppFilledButton(
                            text: AppLocalizations.of(context)!.scanReceipt,
                            onTap: () {
                              value.getReceipt(context);
                            }),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildMediaButtons(ThemeColors theme) {
  //   return Container(
  //     width: double.infinity,
  //     decoration: BoxDecoration(
  //       color: theme.secondaryBackground,
  //       borderRadius: BorderRadius.circular(10.r),
  //     ),
  //     child: Padding(
  //       padding: EdgeInsets.all(14.r),
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //           Expanded(
  //             child: _MediaButton(
  //               icon: Icons.camera_alt,
  //               title: 'Camera',
  //               color: theme.primary,
  //               backgroundColor: theme.primary.withValues(alpha: 0.2),
  //               onTap: () {},
  //             ),
  //           ),
  //           12.wb,
  //           Expanded(
  //             child: _MediaButton(
  //               icon: Icons.photo_library,
  //               title: 'Gallery',
  //               color: const Color(0xFFF9C158),
  //               backgroundColor: const Color(0xFFF9C158).withValues(alpha: 0.2),
  //               onTap: () {},
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }
}

// class _MediaButton extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final Color color;
//   final Color backgroundColor;
//   final VoidCallback onTap;

//   const _MediaButton({
//     required this.icon,
//     required this.title,
//     required this.color,
//     required this.backgroundColor,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: onTap,
//       style: ElevatedButton.styleFrom(
//         backgroundColor: backgroundColor,
//         foregroundColor: color,
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8.r),
//         ),
//         minimumSize: Size(double.infinity, 40.h),
//         padding: EdgeInsets.symmetric(horizontal: 16.w),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, size: 18.r),
//           8.wb,
//           AppText(
//             text: title,
//             fontSize: 13.sp,
//             fontWeight: FontWeight.w500,
//             color: color,
//           ),
//         ],
//       ),
//     );
//   }
// }
