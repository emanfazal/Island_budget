import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/transaction_tile.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:spender/util/router/paths.dart';

class AddTransactionSelectionView extends StatefulWidget {
  const AddTransactionSelectionView({super.key});

  @override
  State<AddTransactionSelectionView> createState() =>
      _AddTransactionSelectionViewState();
}

class _AddTransactionSelectionViewState
    extends State<AddTransactionSelectionView> {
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

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: theme.primaryBackground,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          leading: Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: theme.primaryText,
                size: 22.r,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
          title: AppText(
            text: AppLocalizations.of(context)!.addTransaction,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: theme.primaryText,
          ),
          centerTitle: true,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // SVG Image placeholder - you can replace with actual SVG
                  SvgPicture.network(
                    "https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/assets-3ajpcu/assets/dippg4xy7gns/20922972_56Z_2111.w012.n001.13B.p12.13_1.svg",
                    width: 1.sw,
                    height: 260.h,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 16.w),
                    child: AppText(
                      text: AppLocalizations.of(context)!.whatKindTransaction,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
              32.hb,
              Column(
                children: [
                  Consumer<AddTransactionProvider>(
                    builder: (context, provider, child) => Row(
                      children: [
                        20.wb,
                        _TransactionTypeCard(
                          iscardSelected: true,
                          title: AppLocalizations.of(context)!.addExpense,
                          icon: Icons.account_balance_wallet,
                          iconColor: theme.primaryText,
                          backgroundColor: theme.secondaryBackground,
                          textColor: theme.primaryText,
                          isSelected: provider.selectedTransactionTypes == TransactionTypeEnum.expense, // Check if this is selected
                          onTap: () {
                            provider.setTransactionType(TransactionTypeEnum.expense);
                            GoRouter.of(context).push(RoutePaths.addTransactions);
                          },
                        ),
                        12.wb,
                        _TransactionTypeCard(
                          title: AppLocalizations.of(context)!.addIncome,
                          icon: Icons.credit_card,
                          iconColor: theme.primaryText,
                          backgroundColor: theme.secondaryBackground,
                          textColor: theme.primaryText,
                          isSelected: provider.selectedTransactionTypes == TransactionTypeEnum.income, // Check if this is selected
                          onTap: () {
                            provider.setTransactionType(TransactionTypeEnum.income);
                            GoRouter.of(context).push(RoutePaths.addTransactions);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              32.hb,
              Container(
                width: 1.sw,
                decoration: BoxDecoration(
                  color: theme.secondaryBackground,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(16.r),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(top: 16.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppText(
                              text: AppLocalizations.of(context)!.transaction,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            GestureDetector(
                              onTap:  (){
                                GoRouter.of(context).push(RoutePaths.transactionHistoryScreen);

                              },
                              child: AppText(
                                text: AppLocalizations.of(context)!.seeAll,
                                fontSize: 15.sp,
                                color: theme.primary,
                              ),
                            ),

                          ],
                        ),
                      ),
                      16.hb,
                      Consumer<AddTransactionProvider>(
                        builder: (context, provider, child) => Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          color: theme.secondaryBackground,
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: provider.dailyTransactions.length,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final transaction =
                              provider.dailyTransactions[index];
                              return TransactionTile(
                                  transaction: transaction, showBorder: false);
                            },
                          ),
                        ),
                      ),
                      10.hb,
                    ],
                  ),
                ),
              ),
              20.hb,
            ],
          ),
        ),
      ),
    );
  }
}

class _TransactionTypeCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onTap;
  final bool isSelected; // Add a new parameter to check if the card is selected
  final bool iscardSelected; // Add a new parameter to check if the card is selected

  const _TransactionTypeCard({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.textColor,
    required this.onTap,
    this.isSelected = false, // Default value is false
    this.iscardSelected = false, // Default value is false
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120.w,
        height: 90.h,
        decoration: BoxDecoration(
          color: iscardSelected ? theme.primary : backgroundColor, // If selected, use primary color
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(10.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 34.r,
                height: 34.r,
                decoration: BoxDecoration(
                  color: iscardSelected ? Colors.transparent : theme.primaryBackground, // If selected, set icon color to white
                ),
                child: Icon(
                  icon,
                  color: iconColor, // If selected, set icon color to white
                  size: 20.r,
                ),
              ),
              8.hb,
              AppText(
                text: title,
                fontSize: 13.sp,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500, // If selected, bold text
                color: isSelected ? theme.secondaryBackground : textColor, // If selected, change text color to white
              ),
            ],
          ),
        ),
      ),
    );
  }
}
