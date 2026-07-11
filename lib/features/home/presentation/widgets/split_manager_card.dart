import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_glowing_container.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_splits/presentation/providers/add_split_provider.dart';
import 'package:spender/features/home/presentation/widgets/split_card_slider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/toast/toast.dart';

class SplitManagerCard extends StatelessWidget {
  const SplitManagerCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return AppGlowingContainer(

      height: 200.h,
      glowColor: theme.primary,
      backgroundColor: theme.secondaryBackground,
      borderColor: theme.alternate,
      glowTopRight: true,
      glowBottomRight: true,
      child: Stack(
        clipBehavior: Clip.none, // 🔑 VERY IMPORTANT
        children: [
          Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: 16.w,
                  right: 16.w,
                  top: 16.h,
                  bottom: 8.h,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      text: AppLocalizations.of(context)!.splits,
                      color: theme.primaryText,
                      fontWeight: FontWeight.w500,
                      fontSize: 15.sp,
                    ),
                    Consumer<AddSplitProvider>(
                      builder: (context, provider, child) => InkWell(
                        onTap: () {
                          if (provider.splits.length < 10) {
                            GoRouter.of(context).push(RoutePaths.addSplit);
                          } else {
                            showToast(
                              msg: AppLocalizations.of(context)!
                                  .limitExceedSplits,
                              color: theme.error,
                            );
                          }
                        },
                        borderRadius: BorderRadius.circular(8.r),
                        child: Icon(
                          Icons.add,
                          color: theme.primaryText,
                          size: 22.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Spacer for header height
              SizedBox(height: 100.h),
            ],
          ),

          /// ✅ CORRECT POSITIONED SLIDER
          Positioned(
            left: 16.w,
            right: 16.w,
            bottom: -40.h,
            child: SizedBox(
              height: 180.h,
              child: SplitCardSlider(),
            ),
          ),
        ],
      ),

    );
  }
}
