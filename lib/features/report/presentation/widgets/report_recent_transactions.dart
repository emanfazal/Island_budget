import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/transaction_tile.dart';
import 'package:spender/features/report/presentation/providers/report_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:tabler_icons/tabler_icons.dart';

class ReportRecentTransactions extends StatefulWidget {
  const ReportRecentTransactions({super.key});

  @override
  State<ReportRecentTransactions> createState() =>
      _ReportRecentTransactionsState();
}

class _ReportRecentTransactionsState extends State<ReportRecentTransactions> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final l10n = AppLocalizations.of(context)!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        width: 1.sw,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header section
            InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    text: l10n.recentTransactions,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  Row(
                    children: [
                      AppText(
                        text: l10n.seeAll,
                        color: theme.secondaryText,
                        fontSize: 12.sp,
                      ),
                      4.wb,
                      Icon(
                        TablerIcons.chevron_right,
                        color: theme.secondaryText,
                        size: 18.sp,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            14.hb,

            // Transactions list
            Consumer<ReportProvider>(
              builder: (context, provider, child) => ListView.separated(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: provider.transactions.length,
                itemBuilder: (context, index) {
                  final transaction = provider.transactions[index];
                  return TransactionTile(
                    transaction: transaction,
                  );
                },
                separatorBuilder: (context, index) => 10.hb,
              ),
            )
          ],
        ),
      ),
    );
  }
}
