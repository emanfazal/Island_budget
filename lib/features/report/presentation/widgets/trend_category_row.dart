import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_glowing_container.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:tabler_icons/tabler_icons.dart';

class TrendCategoryRow extends StatelessWidget {
  const TrendCategoryRow({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Row(
      spacing: 10.w,
      children: [
        Expanded(
          child: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () {},
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: Container(
                width: 56.w,
                height: 56.h,
                decoration: BoxDecoration(
                  color: theme.alternate,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: AppGlowingContainer(
                  glowColor: theme.primary,
                  backgroundColor: theme.secondaryBackground,
                  borderColor: theme.alternate,
                  glowTopRight: true,
                  glowTopLeft: true,
                  child: Align(
                    alignment: AlignmentDirectional.center,
                    child: Padding(
                      padding: EdgeInsets.all(1.r),
                      child: Container(
                        width: 1.sw,
                        height: 1.sh,
                        decoration: BoxDecoration(
                          color: theme.secondaryBackground,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: Row(
                            children: [
                              Container(
                                width: 36.r,
                                height: 36.r,
                                decoration: BoxDecoration(
                                  color: theme.seconderyLite,
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Align(
                                  alignment: AlignmentDirectional.center,
                                  child: Icon(
                                    TablerIcons.chart_bar,
                                    color: const Color(0xFF04C7B8),
                                    size: 22.sp,
                                  ),
                                ),
                              ),
                              8.wb,
                              AppText(
                                text: AppLocalizations.of(context)!.trends,
                                color: const Color(0xFFC6EC9F),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () {},
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: Container(
                width: 56.w,
                height: 56.h,
                decoration: BoxDecoration(
                  color: theme.alternate,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: AppGlowingContainer(
                  glowColor: theme.primary,
                  backgroundColor: theme.secondaryBackground,
                  borderColor: theme.alternate,
                  glowTopRight: true,
                  glowTopLeft: true,
                  child: Align(
                    alignment: AlignmentDirectional.center,
                    child: Padding(
                      padding: EdgeInsets.all(1.r),
                      child: Container(
                        width: 1.sw,
                        height: 1.sh,
                        decoration: BoxDecoration(
                          color: theme.secondaryBackground,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: Row(
                            children: [
                              Container(
                                width: 36.r,
                                height: 36.r,
                                decoration: BoxDecoration(
                                  color: theme.seconderyLite,
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Align(
                                  alignment: AlignmentDirectional.center,
                                  child: Icon(
                                    TablerIcons.chart_pie_4,
                                    color: const Color(0xFFC70498),
                                    size: 22.sp,
                                  ),
                                ),
                              ),
                              8.wb,
                              AppText(
                                text: AppLocalizations.of(context)!.categories,
                                color: const Color(
                                    0xFFC6EC9F), // Keeping the specific color
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
