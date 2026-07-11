import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_glowing_container.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:tabler_icons/tabler_icons.dart';

class TagsManagerWidget extends StatelessWidget {
  const TagsManagerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    final List<String> tags = [
      "Office",
      "Family",
      "Friends",
      "School",
      "Online",
    ];

    return AppGlowingContainer(
      height: 150.h,
      glowColor: theme.primary,
      backgroundColor: theme.secondaryBackground,
      borderColor: theme.alternate,
      glowTopRight: true,
      glowBottomRight: true,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: theme.alternate),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// ───── Header ─────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  text: "Tags",
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: theme.primaryText,
                ),
                Icon(
                  TablerIcons.chevron_right,
                  size: 18.sp,
                  color: theme.secondaryText,
                ),
              ],
            ),

            12.h.verticalSpace,

            /// ───── Tags ─────
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: tags.map((tag) {
                return Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF8A50), // orange pill
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: AppText(
                    text: "#$tag",
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
