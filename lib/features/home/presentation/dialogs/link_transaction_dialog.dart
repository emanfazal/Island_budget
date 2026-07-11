import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/transaction_tile.dart';
import 'package:spender/features/add_reminder/domain/model/reminder_model.dart';
import 'package:spender/features/add_reminder/presentation/providers/add_reminder_provider.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/toast/toast.dart';

void linkTransactionDialog(
    {required BuildContext context, required ReminderModel reminder}) {
  final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

  Future<void> updateReminder(String id) async {
    loading(context);
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      await Provider.of<AddReminderProvider>(context, listen: false)
          .updateReminder(
              context: context, value: reminder.copyWith(transactionId: id));
      if (!context.mounted) return;
      GoRouter.of(context).pop();
      showToast(
          msg: AppLocalizations.of(context)!.reminderLinkedSuccessfully,
          color: theme.success);
    } on MessageException catch (e) {
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
  }

  showDialog<void>(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: theme.secondaryBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Container(
          width: 0.9.sw,
          padding: EdgeInsets.all(20.r),
          child: Consumer<AddTransactionProvider>(
            builder: (context, provider, child) {
              final transactions = provider.dailyTransactions
                  .where(
                      (txn) => txn.transactionType == reminder.transactionType)
                  .toList();

              /// MAX HEIGHT THE DIALOG CAN TAKE
              final maxDialogHeight = 0.7.sh;

              /// ESTIMATE MIN REQUIRED HEIGHT = title + padding + itemCount * tileHeight
              double estimatedListHeight = (transactions.length * 80.h) + 120.h;

              /// Final dialog height: min(estimated, max)
              double finalHeight = estimatedListHeight > maxDialogHeight
                  ? maxDialogHeight
                  : estimatedListHeight;

              return ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: finalHeight,
                  minHeight: 150.h,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// TITLE
                    AppText(
                      text: AppLocalizations.of(context)!.allTransactions,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryText,
                    ),

                    16.hb,

                    /// LIST (becomes scrollable if large)
                    Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: transactions.length,
                        itemBuilder: (context, index) {
                          final txn = transactions[index];
                          return Padding(
                            padding: EdgeInsets.only(bottom: 10.h),
                            child: InkWell(
                                splashColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await updateReminder(txn.id ?? "");
                                },
                                child: TransactionTile(transaction: txn)),
                          );
                        },
                      ),
                    ),

                    20.hb,

                    /// CLOSE BUTTON
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: AppText(
                          text: AppLocalizations.of(context)!.close,
                          fontSize: 14.sp,
                          color: theme.secondaryText,
                        ),
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ),
      );
    },
  );
}
