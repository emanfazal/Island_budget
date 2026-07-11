import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_splits/presentation/providers/add_split_provider.dart';
import 'package:spender/features/home/presentation/widgets/split_bill_card_widget.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:tabler_icons/tabler_icons.dart';

class SplitCardSlider extends StatelessWidget {
  const SplitCardSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<AddSplitProvider>(
      builder: (context, provider, child) {
        final splits = provider.splits;

        return SizedBox(
          height: 180.h, // 👈 total space (base + floating cards)
          child: Stack(
            clipBehavior: Clip.none,
            children: [

              /// ───────── BASE CONTAINER (FIXED) ─────────
              Container(
                height: 120.h,
                margin: EdgeInsets.symmetric(horizontal: 10.w),
                decoration: BoxDecoration(
                  color: theme.secondaryBackground,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                alignment: Alignment.center,
                child: splits.isEmpty
                    ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 30.h,
                      width: 30.h,
                      decoration: BoxDecoration(
                        color: theme.alternate,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Icon(
                        TablerIcons.plus,
                        color: theme.primaryText,
                        size: 22.sp,
                      ),
                    ),
                    10.hb,
                    AppText(
                      text:
                      AppLocalizations.of(context)!.noSplitsYet,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: theme.primaryText,
                    ),
                  ],
                )
                    : null,
              ),

              /// ───────── FLOATING SPLIT CARDS ─────────
              if (splits.isNotEmpty)
                Positioned(
                  left: 18.w,
                  right: 0,
                  bottom: -45.h, // 👈 overlap effect
                  child: SizedBox(
                    height: 180.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: splits.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(right: 10.w),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () {
                              GoRouter.of(context).push(
                                RoutePaths.splitDetail,
                                extra: splits[index],
                              );
                            },
                            child: SplitBillCardWidget(
                              split: splits[index],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
