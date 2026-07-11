import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/transaction_tile.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class TransactionListSection extends StatelessWidget {
  const TransactionListSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<AddTransactionProvider>(
      builder: (context, provider, child) {
        if (provider.dailyTransactions.isEmpty) {
          return Center(
            child: Padding(
              padding: EdgeInsets.only(top: 80.h),
              child: Column(
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 60.r,
                    color: theme.secondaryText.withValues(
                      alpha: (0.5),
                    ),
                  ),
                  16.hb,
                  AppText(
                    text: AppLocalizations.of(context)!
                        .noTransactionOnSelectedDay,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: theme.secondaryText.withValues(alpha: 0.8),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          itemCount: provider.dailyTransactions.length,
          itemBuilder: (context, index) {
            final transaction = provider.dailyTransactions[index];
            return Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: TransactionTile(
                transaction: transaction,
              ),
            );
          },
        );
      },
    );
  }
}
