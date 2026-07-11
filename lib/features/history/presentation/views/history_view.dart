import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/calander_row_section.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/history/presentation/widgets/all_filter_widget.dart';
import 'package:spender/features/history/presentation/widgets/transaction_summary.dart';
import 'package:spender/features/history/presentation/widgets/transaction_tab_section.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:tabler_icons/tabler_icons.dart';

class HistoryView extends StatefulWidget {
  const HistoryView({super.key});

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {
  @override
  void initState() {
    super.initState();
    final provider =
        Provider.of<AddTransactionProvider>(context, listen: false);
    Future.delayed(
        const Duration(milliseconds: 100), () => provider.getTransactions());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: theme.secondaryBackground,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(
              text: AppLocalizations.of(context)!.history,
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
            ),
            Row(
              children: [
                InkWell(
                  onTap: () {
                    GoRouter.of(context).push(RoutePaths.searchTransaction);
                  },
                  borderRadius: BorderRadius.circular(10.r),
                  child: Container(
                    width: 34.w,
                    height: 34.w,
                    decoration: BoxDecoration(
                      border: Border.all(color: theme.alternate),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      TablerIcons.search,
                      color: theme.primaryText,
                      size: 18.sp,
                    ),
                  ),
                ),
                12.wb,
                InkWell(
                  onTap: () {
                    showModalBottomSheet<void>(
                      isScrollControlled: true,
                      backgroundColor: Color(0x65000000),
                      context: context,
                      builder: (context) {
                        return GestureDetector(
                          onTap: () {
                            FocusScope.of(context).unfocus();
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                          child: Padding(
                            padding: MediaQuery.viewInsetsOf(context),
                            child: AllFilterWidget(),
                          ),
                        );
                      },
                    );
                  },
                  borderRadius: BorderRadius.circular(10.r),
                  child: Container(
                    width: 34.w,
                    height: 34.w,
                    decoration: BoxDecoration(
                      border: Border.all(color: theme.alternate),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      TablerIcons.filter,
                      color: theme.primaryText,
                      size: 18.sp,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          Consumer<AddTransactionProvider>(
            builder: (context, provider, child) => CalanderRowSection(
                screen: "history", transactions: provider.transactions),
          ),
          TransactionSummarySection(),
          Expanded(child: TransactionTabsSection()),
        ],
      ),
    );
  }
}
