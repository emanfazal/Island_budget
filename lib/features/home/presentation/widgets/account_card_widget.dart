import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/functions/app_functions.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/home/presentation/providers/home_animation_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/gen/assets.gen.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:tabler_icons/tabler_icons.dart';

class AccountsCardWidget extends StatefulWidget {
  const AccountsCardWidget({
    required this.account,
    this.width,
    super.key,
  });

  final AccountModel account;
  final double? width;

  @override
  State<AccountsCardWidget> createState() => _AccountsCardWidgetState();
}

class _AccountsCardWidgetState extends State<AccountsCardWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: 105.h,
        maxHeight: 125.h,
      ),
      child: Container(
        width: widget.width?.w,
        decoration: BoxDecoration(
          color: theme.seconderyLite,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: theme.alternate),
        ),
        child: Row(
          children: [

            /// ───────── LEFT GLASS PANEL ─────────
            SizedBox(
              width: 130.w,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.r),
                  bottomLeft: Radius.circular(10.r),
                ),
                child: Stack(
                  children: [

                    /// 🔹 BASE DARK LAYER
                    Container(color: theme.alternate),

                    /// 🔹 SOFT RADIAL GLOW (same as MoneyManager)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: const Alignment(-0.3, -0.6), // 🔥 top-left glow
                            radius: 1.2,
                            colors: [
                              theme.secondary.withValues(alpha: 0.35),
                              theme.secondaryBackground,
                            ],
                            stops: const [0.0, 0.7],
                          ),
                        ),
                      ),
                    ),

                    /// 🔹 ANIMATED BOTTOM GLOW LINE
                    Consumer<HomeAnimationProvider>(
                      builder: (context, animProvider, _) => Align(
                        alignment: Alignment.bottomLeft,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 900),
                          width: animProvider.bottomLineAnim ? 260.w : 0.w,
                          height: 10.h,
                          // decoration: BoxDecoration(
                          //   gradient: LinearGradient(
                          //     colors: [theme.primary, theme.secondary],
                          //     begin: Alignment.bottomLeft,
                          //     end: Alignment.topRight,
                          //   ),
                          //   borderRadius: BorderRadius.circular(10.r),
                          // ),
                        ),
                      ),
                    ),

                    /// 🔹 GLASS BLUR LAYER
                    BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            /// LOGO
                            Container(
                              width: 32.r,
                              height: 32.r,
                              padding: EdgeInsets.all(5.r),
                              decoration: BoxDecoration(
                                color: theme.secondaryBackground.withValues(alpha: 0.85),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: Image.asset(
                                Assets.pngs.spendrLogo.path,
                                fit: BoxFit.contain,
                              ),
                            ),

                            const Spacer(),

                            /// ACCOUNT NAME
                            AppText(
                              text: widget.account.nickName ?? "Cash expenses",
                              fontSize: 12.sp,
                              color: theme.primaryText,
                            ),

                            /// ACCOUNT NUMBER
                            AppText(
                              text:
                              '${AppLocalizations.of(context)!.no} - ${widget.account.number ?? "XXXX XXXX 9865"}',
                              fontSize: 11.sp,
                              color: theme.secondaryText,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),


            /// ───────── RIGHT CONTENT ─────────
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 10.w,
                  vertical: 8.h,
                ),
                child: Column(
                  children: [

                    /// BALANCE
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        AppText(
                          text:
                          '\$ ${AppFunctions.formatNumber(widget.account.balance ?? 0)}',
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: theme.primaryText,
                        ),
                        4.wb,
                        Icon(
                          TablerIcons.arrow_up_right,
                          size: 18.sp,
                          color: theme.error,
                        ),
                      ],
                    ),

                    const Spacer(),

                    /// DATE + TIME
                    Row(
                      children: [
                        AppText(
                          text: DateFormat("hh:mm a").format(
                            widget.account.createdAt?.toDate() ??
                                DateTime.now(),
                          ),
                          fontSize: 11.sp,
                          color: theme.secondaryText,
                        ),
                        6.wb,
                        Icon(
                          TablerIcons.clock,
                          size: 12.sp,
                          color: theme.secondaryText,
                        ),
                        6.wb,
                        AppText(
                          text: DateFormat("dd MMM").format(
                            widget.account.createdAt?.toDate() ??
                                DateTime.now(),
                          ),
                          fontSize: 11.sp,
                          color: theme.secondaryText,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
