import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';

class OnboardingContentWidget extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final ThemeColors theme;

  const OnboardingContentWidget({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.theme,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// ===============================
        /// Top Section (curved + image)
        /// ===============================
        SizedBox(
          height: 460.h,
          width: 1.sw,
          child: Stack(
            alignment: Alignment.center,
            children: [
              /// Curved background (outer dome)
              Transform.translate(
                offset: Offset(0, -230.h),
                child: Transform.scale(
                  scaleX: 2.0,
                  scaleY: 2.0,
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(1000.r),
                      bottomRight: Radius.circular(1000.r),
                    ),
                    child: Container(
                      width: 260.w,
                      height: 480.h,
                      color: theme.primary,
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          /// Optional inner accent layer
                          Transform.translate(
                            offset: Offset(0, 470.h),
                            child: Transform.scale(
                              scaleX: 2.1,
                              scaleY: 2.1,
                              child: Container(
                                width: double.infinity,
                                height: 480.h,
                                decoration: BoxDecoration(
                                  color: theme.primary,
                                  borderRadius: BorderRadius.circular(5000.r),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(50.r),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color:
                                          theme.primary.withValues(alpha: 0.8),
                                      borderRadius:
                                          BorderRadius.circular(5000.r),
                                      border: Border.all(
                                        color: theme.primaryText
                                            .withValues(alpha: 0.1),
                                        width: 35.r,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              /// ===============================
              /// Foreground image (inside pocket)
              /// ===============================
              Positioned(
                bottom: -20.h,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.network(
                    image,
                    width: 260.w,
                    height: 420.h,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
        ),

        /// ===============================
        /// Text Section
        /// ===============================
        Padding(
          padding: EdgeInsets.only(top: 32.h, left: 24.w, right: 24.w),
          child: Column(
            children: [
              AppText(
                text: title,
                textAlign: TextAlign.center,
                color: theme.primaryText,
                fontWeight: FontWeight.w600,
                fontSize: 24.sp,
                height: 1.5,
              ),
              12.hb,
              AppText(
                text: subtitle,
                textAlign: TextAlign.center,
                color: theme.secondaryText,
                fontSize: 13.sp,
                height: 1.5,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
