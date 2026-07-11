import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/gen/assets.gen.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialMediaBottomsheet extends StatelessWidget {
  const SocialMediaBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: 1.sw,
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          boxShadow: [
            BoxShadow(
              color: const Color(0x33000000),
              blurRadius: 20.r,
              spreadRadius: 12.r,
            ),
          ],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.r),
            topRight: Radius.circular(20.r),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            16.hb,
            Container(
              width: 60.r,
              height: 4.r,
              decoration: BoxDecoration(
                color: theme.primary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            16.hb,
            AppText(
              text: AppLocalizations.of(context)!.followUs,
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: theme.primaryText,
            ),
            8.hb,
            AppText(
              text: AppLocalizations.of(context)!.stayUpdated,
              textAlign: TextAlign.center,
              fontSize: 12.sp,
              color: theme.secondaryText,
              height: 1.3.h,
            ),
            20.hb,

            // Social Media Platforms
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: [
                  _buildSocialMediaItem(
                    context,
                    icon: Assets.svgs.facebook,
                    title: AppLocalizations.of(context)!.facebook,
                    subtitle: AppLocalizations.of(context)!.facebookDescription,
                    username: "@SpenderApp",
                    url: "https://facebook.com",
                    theme: theme,
                  ),
                  12.hb,
                  _buildSocialMediaItem(
                    context,
                    icon: Assets.svgs.instagram,
                    title: AppLocalizations.of(context)!.instagram,
                    subtitle:
                        AppLocalizations.of(context)!.instagramDescription,
                    username: "@spender.app",
                    url: "https://instagram.com",
                    theme: theme,
                  ),
                  12.hb,
                  _buildSocialMediaItem(
                    context,
                    icon: Assets.svgs.twitter,
                    title: AppLocalizations.of(context)!.twitter,
                    subtitle: AppLocalizations.of(context)!.twitterDescription,
                    username: "@spender_app",
                    url: "https://twitter.com",
                    theme: theme,
                  ),
                  12.hb,
                  _buildSocialMediaItem(
                    context,
                    icon: Assets.svgs.tiktok,
                    title: AppLocalizations.of(context)!.tiktok,
                    subtitle: AppLocalizations.of(context)!.tiktokDescription,
                    username: "@spender.finance",
                    url: "https://tiktok.com",
                    theme: theme,
                  ),
                  12.hb,
                  _buildSocialMediaItem(
                    context,
                    icon: Assets.svgs.linkedin,
                    title: AppLocalizations.of(context)!.linkedin,
                    subtitle: AppLocalizations.of(context)!.linkedinDescription,
                    username: "Spender Financial",
                    url: "https://linkedin.com",
                    theme: theme,
                  ),
                  20.hb,
                ],
              ),
            ),

            // Close Button
            Padding(
              padding: EdgeInsets.only(
                left: 16.w,
                right: 16.w,
                bottom: 24.h,
              ),
              child: SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    backgroundColor: theme.primary.withValues(alpha: 0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: AppText(
                    text: AppLocalizations.of(context)!.close,
                    color: theme.primary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialMediaItem(
    BuildContext context, {
    required SvgGenImage icon,
    required String title,
    required String subtitle,
    required String username,
    required String url,
    required ThemeColors theme,
  }) {
    return GestureDetector(
      onTap: () => _launchSocialMedia(context, url),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: theme.primaryBackground,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: theme.lineColor,
            width: 1.r,
          ),
        ),
        child: Row(
          children: [
            // Icon Container
            Container(
              width: 44.r,
              height: 44.r,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Center(
                child: SvgPicture.asset(
                  icon.path,
                  width: 22.r,
                  height: 22.r,
                ),
              ),
            ),
            12.wb,

            // Text Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AppText(
                        text: title,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.primaryText,
                      ),
                      const Spacer(),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: theme.secondaryText,
                        size: 14.r,
                      ),
                    ],
                  ),
                  4.hb,
                  AppText(
                    text: subtitle,
                    fontSize: 11.sp,
                    color: theme.secondaryText,
                  ),
                  2.hb,
                  AppText(
                    text: username,
                    fontSize: 11.sp,
                    color: theme.secondaryText,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchSocialMedia(BuildContext context, String url) async {
    try {
      final uri = Uri.parse(url);

      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!context.mounted) return;
      GoRouter.of(context).pop();
    } catch (e) {
      log('Error launching URL: $e');
      // You can show an error toast here if needed
    }
  }
}
