import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_transactions/presentation/bottomsheets/amount_bottom_sheet.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class TransactionAmountWidget extends StatelessWidget {
  const TransactionAmountWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Consumer<AddTransactionProvider>(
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
          width: 1.sw,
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
}
