import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/transaction_tile.dart';
import 'package:spender/features/add_account/presentation/providers/account_detail_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class AccountTransactionList extends StatelessWidget {
  const AccountTransactionList({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return  Consumer<AccountDetailProvider>(
      builder: (context, provider, _) {
        final transactions = provider.filteredDailyTransactions;

        if (transactions.isEmpty) {
          return Center(
            child: AppText(
              text: AppLocalizations.of(context)!.noTransactionsFound,
            ),
          );
        }

        return ListView.builder(
          itemCount: transactions.length,
          itemBuilder: (context, index) {
            return TransactionTile(transaction: transactions[index]);
          },
        );
      },
    );
    ;
  }
}
