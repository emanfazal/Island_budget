import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_transactions/presentation/bottomsheets/accounts_bottom_sheet.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class TransactionAccountSelectionWidget extends StatelessWidget {
  const TransactionAccountSelectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Consumer<AddTransactionProvider>(
      builder: (context, provider, child) => InkWell(
        onTap: () {
          showModalBottomSheet<void>(
              backgroundColor: theme.secondaryBackground,
              context: context,
              builder: (context) => const AccountsBottomSheet());
        },
        child: Container(
          width: 1.sw,
          height: 80.h,
          decoration: BoxDecoration(
            color: theme.secondaryBackground,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40.r,
                      height: 40.r,
                      decoration: BoxDecoration(
                        color: const Color(0x340666EB),
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                          provider.selectedAccount?.bankAccount?.icon() ??
                              provider.selectedAccount?.digitalWallet?.icon() ??
                              ''),
                    ),
                    10.wb,
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          text: provider.selectedAccount?.nickName ?? '',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                        2.hb,
                        AppText(
                          text:
                              '${AppLocalizations.of(context)!.balance}: \$${provider.selectedAccount?.balance}',
                          fontSize: 13.sp,
                          color: theme.secondaryText,
                        ),
                      ],
                    ),
                  ],
                ),
                Icon(
                  Icons.arrow_drop_down,
                  color: theme.primaryText,
                  size: 20.r,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
