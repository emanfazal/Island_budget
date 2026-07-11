import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/functions/app_functions.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/add_transactions/presentation/bottomsheets/delete_transaction_bottomsheet.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/toast/toast.dart';
import 'package:tabler_icons/tabler_icons.dart';

class TransactionTile extends StatelessWidget {
  final TransactionModel transaction;
  final bool showBorder;

  const TransactionTile({
    required this.transaction,
    this.showBorder = true,
    super.key,
  });

  Future<void> deleteTransaction(BuildContext context) async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      final provider = Provider.of<AddTransactionProvider>(context, listen: false);
      await provider.deleteTransaction(
          context: context, transaction: transaction);
      showToast(msg: AppLocalizations.of(context)!.transactionDeletedMessage, color: theme.success);
      GoRouter.of(context).pop();
    } on MessageException catch (e) {
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return GestureDetector(
      onLongPress: () async {
        bool response = await showDeleteConfirmation(
          context: context,
          title: AppLocalizations.of(context)!.deleteTransaction,
          message: AppLocalizations.of(context)!
              .deleteTransactionConfirmation,
          cancelText: AppLocalizations.of(context)!.cancel,
          deleteText: AppLocalizations.of(context)!.delete,
        );
        if (response) {
          await deleteTransaction(context);
        }
      },
      onTap: () {
        GoRouter.of(context)
            .push(RoutePaths.transactionDetail, extra: transaction);
      },
      child: Container(
        width: 1.sw,
        height: 70.h,
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          borderRadius: BorderRadius.circular(10.r),

        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          child: Row(
            children: [
              // Icon container
              Container(
                width: 44.r,
                height: 44.r,
                decoration: BoxDecoration(
                  color: transaction.category?.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Align(
                  alignment: AlignmentDirectional.center,
                  child: Icon(
                    transaction.category?.icon,
                    color: transaction.category?.color,
                    size: 20.sp,
                  ),
                ),
              ),
              12.wb,

              // Title and date
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: transaction.category?.title() ?? "",
                      fontSize: 14.sp,
                    ),
                    4.hb,
                    AppText(
                      text: DateFormat("dd MMM, yyyy").format(
                          transaction.date?.toDate() ?? DateTime.now()),
                      color: theme.secondaryText,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
              ),

              // Amount
              Row(
                children: [
                  AppText(
                    text: transaction.transactionType == TransactionTypeEnum.income
                        ? '+ \$${AppFunctions.formatNumber(transaction.amount ?? 0)}'
                        : '- \$${AppFunctions.formatNumber(transaction.amount ?? 0)}',
                    color: transaction.transactionType == TransactionTypeEnum.income
                        ? theme.primary
                        : theme.error,
                    fontSize: 14.sp,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
