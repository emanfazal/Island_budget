import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/presentation/providers/account_detail_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:tabler_icons/tabler_icons.dart';

class AccountDetailCard extends StatefulWidget {
  const AccountDetailCard({
    required this.account,
    super.key,
  });
  final AccountModel account;

  @override
  State<AccountDetailCard> createState() => _AccountDetailCardState();
}

class _AccountDetailCardState extends State<AccountDetailCard> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: Container(
        width: 1.sw,
        height: 140.h,
        decoration: BoxDecoration(
          color: theme.seconderyLite,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: theme.alternate,
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10.r),
                topLeft: Radius.circular(10.r),
              ),
              child: Container(
                width: 130.w,
                height: 1.sh,
                decoration: BoxDecoration(
                  color: theme.alternate,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10.r),
                    topLeft: Radius.circular(10.r),
                  ),
                ),
                child: Stack(
                  children: [
                    Container(
                      width: 18.w,
                      height: 1.h,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 25.r,
                            color: theme.primary,
                            offset: Offset(
                              0.0,
                              2.h,
                            ),
                            spreadRadius: 25.r,
                          )
                        ],
                      ),
                    ),
                    ClipRRect(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: 10.w,
                          sigmaY: 10.h,
                        ),
                        child: Container(
                          width: 1.sw,
                          height: 1.sh,
                          decoration: BoxDecoration(
                            color: theme.transparent,
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 12.w, vertical: 4.h),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 32.r,
                                  height: 32.r,
                                  decoration: BoxDecoration(
                                    color: theme.secondaryBackground,
                                    borderRadius: BorderRadius.circular(6.r),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(5.r),
                                    child: Image.asset(
                                      widget.account.bankAccount?.icon() ??
                                          widget.account.digitalWallet
                                              ?.icon() ??
                                          "",
                                      width: 200.r,
                                      height: 200.r,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppText(
                                      text: widget.account.nickName ?? "N/A",
                                      color: theme.primaryText,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    AppText(
                                      text:
                                          '${AppLocalizations.of(context)!.no} - ${widget.account.number ?? "N/A"}',
                                      color: theme.secondaryText,
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppText(
                            text: DateFormat("HH:mm a").format(
                                widget.account.createdAt?.toDate() ??
                                    DateTime.now()),
                            color: theme.secondaryText,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),
                          4.wb,
                          Container(
                            width: 4.r,
                            height: 4.r,
                            decoration: BoxDecoration(
                              color: theme.secondaryText,
                              borderRadius: BorderRadius.circular(5.r),
                            ),
                          ),
                          4.wb,
                          AppText(
                            text: DateFormat("dd MMM").format(
                                widget.account.createdAt?.toDate() ??
                                    DateTime.now()),
                            color: theme.secondaryText,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),
                        ],
                      ),
                      5.hb,
                      Row(
                        children: [
                          Icon(
                            TablerIcons.wallet,
                            color: theme.primaryText,
                            size: 14.sp,
                          ),
                          4.wb,
                          AppText(
                            text: widget.account.balance.toString(),
                            color: theme.primaryText,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Consumer<AccountDetailProvider>(
                    builder: (context, provider, child) => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Expense Section
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  TablerIcons.arrow_up_right,
                                  color: theme.error,
                                  size: 18.sp,
                                ),
                                SizedBox(width: 6.w),
                                AppText(
                                  text: AppLocalizations.of(context)!.expense,
                                  color: theme.secondaryText,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                            AppText(
                              text: "\$ ${provider.expense}",
                              color: theme.primaryText,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),

                        /// Income Section
                        InkWell(
                          borderRadius: BorderRadius.circular(8.r),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    TablerIcons.arrow_down_left,
                                    color: theme.primary,
                                    size: 18.sp,
                                  ),
                                  SizedBox(width: 6.w),
                                  AppText(
                                    text:
                                        AppLocalizations.of(context)!.income,
                                    color: theme.secondaryText,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),
                              AppText(
                                text: "\$ ${provider.income}",
                                color: theme.primaryText,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
