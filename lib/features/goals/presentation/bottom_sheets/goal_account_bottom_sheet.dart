import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/goals/presentation/providers/add_contribution_provider.dart';
import 'package:spender/features/home/presentation/widgets/account_card_widget.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class GoalAccountBottomSheet extends StatefulWidget {
  const GoalAccountBottomSheet({super.key});

  @override
  State<GoalAccountBottomSheet> createState() => _AccountsBottomSheetState();
}

class _AccountsBottomSheetState extends State<GoalAccountBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    return Consumer<AddAccountProvider>(
      builder: (context, provider, child) {
        final accounts = provider.accounts;
        final accountCount = accounts.length;

        return Container(
          decoration: BoxDecoration(
            color: theme.secondaryBackground,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12.r),
              topRight: Radius.circular(12.r),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title section
              Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      text: AppLocalizations.of(context)!.account,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryText,
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.close,
                        size: 24.sp,
                        color: theme.secondaryText,
                      ),
                      onPressed: () => GoRouter.of(context).pop(),
                    ),
                  ],
                ),
              ),

              // Divider
              Divider(
                height: 1.h,
                color: theme.primaryBackground.withValues(alpha: 0.5),
              ),

              // Accounts list
              accountCount == 0
                  ? Padding(
                      padding: EdgeInsets.symmetric(vertical: 32.h),
                      child: AppText(
                        text: AppLocalizations.of(context)!.noAccountsFound,
                        fontSize: 14.sp,
                        color: theme.secondaryText,
                      ),
                    )
                  : Flexible(
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const ClampingScrollPhysics(),
                        padding: EdgeInsets.only(
                          top: 8.h,
                          bottom: 16.h,
                        ),
                        itemCount: accountCount,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 4.h,
                            ),
                            child: InkWell(
                                onTap: () {
                                  Provider.of<AddContributionProvider>(context,
                                          listen: false)
                                      .selectAccount(accounts[index]);
                                  GoRouter.of(context).pop();
                                },
                                child: AccountsCardWidget(
                                    account: accounts[index])),
                          );
                        },
                      ),
                    ),
            ],
          ),
        );
      },
    );
  }
}
