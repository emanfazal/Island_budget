import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/add_transactions/presentation/bottomsheets/delete_transaction_bottomsheet.dart';
import 'package:spender/features/home/presentation/widgets/account_card_widget.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';

class AllAccountsView extends StatelessWidget {
  const AllAccountsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final accountProvider = Provider.of<AddAccountProvider>(context);
    final accounts = accountProvider.accounts;

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: theme.primaryBackground,
        centerTitle: true,
        title: AppText(
          text: AppLocalizations.of(context)!.allAccounts,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            size: 24.sp,
            color: theme.primaryText,
          ),
          onPressed: () => GoRouter.of(context).pop(),
        ),
      ),
      body: accounts.isEmpty
          ? _emptyState(theme, context)
          : ListView.builder(
        padding: EdgeInsets.all(16.w),
        itemCount: accounts.length,
        itemBuilder: (context, index) {
          final account = accounts[index];

          return Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: GestureDetector(
              /// ✅ TAP → ACCOUNT DETAIL
              onTap: () {
                GoRouter.of(context).push(
                  RoutePaths.accountDetail,
                  extra: account,
                );
              },

              /// ✅ LONG PRESS → DELETE ACCOUNT
              onLongPress: () async {
                final confirm = await showDeleteConfirmation(
                  context: context,
                  title:
                  AppLocalizations.of(context)!.deleteAccount,
                  message: AppLocalizations.of(context)!
                      .deleteAccountConfirmation,
                  cancelText:
                  AppLocalizations.of(context)!.cancel,
                  deleteText:
                  AppLocalizations.of(context)!.delete,
                );

                if (confirm) {
                  await accountProvider.deleteAccount(
                    account: account,
                  );
                }
              },

              child: AccountsCardWidget(account: account),
            ),
          );
        },
      ),
    );
  }

  Widget _emptyState(ThemeColors theme, BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.account_balance_wallet,
            size: 60.sp,
            color: theme.secondaryText,
          ),
          16.hb,
          AppText(
            text: AppLocalizations.of(context)!.noAccountsFound,
            fontSize: 16.sp,
            color: theme.secondaryText,
          ),
        ],
      ),
    );
  }
}
