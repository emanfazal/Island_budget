import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/provider/calender_date_select_provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/calander_row_section.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/presentation/providers/account_detail_provider.dart';
import 'package:spender/features/add_account/presentation/widgets/account_detail_card.dart';
import 'package:spender/features/add_account/presentation/widgets/account_filter_widget.dart';
import 'package:spender/features/add_account/presentation/widgets/account_transaction_tab_section.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/toast/toast.dart';
import 'package:tabler_icons/tabler_icons.dart';

class AccountDetailView extends StatefulWidget {
  final AccountModel account;
  const AccountDetailView({required this.account, super.key});

  @override
  State<AccountDetailView> createState() => _AccountDetailViewState();
}

class _AccountDetailViewState extends State<AccountDetailView> {
  Future<void> getAccountTransactions() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    try {
      final accountDetailProvider =
          Provider.of<AccountDetailProvider>(context, listen: false);
      accountDetailProvider.setAccount(widget.account);
      final calenderProvider =
          Provider.of<CalenderDateSelectProvider>(context, listen: false);
      await accountDetailProvider.getAccountTransactions(
          calenderProvider.selectedDate ?? DateTime.now());
    } on MessageException catch (e) {
      if (!mounted) return;
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    }
  }

  @override
  @override
  void initState() {
    super.initState();

    Future.delayed(
        const Duration(milliseconds: 100), () => getAccountTransactions());
  }


  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: theme.secondaryBackground,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: theme.primaryText,
            size: 24.r,
          ),
          onPressed: () => GoRouter.of(context).pop(),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(
              text: AppLocalizations.of(context)!.account,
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
                            child: AccountFilterWidget(),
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
          Consumer<AccountDetailProvider>(
              builder: (context, provider, child) => CalanderRowSection(
                  screen: "accountDetail",
                  transactions: provider.transactions)),
          AccountDetailCard(account: widget.account),
          Expanded(child: AccountTransactionTabSection()),
        ],
      ),
    );
  }
}
