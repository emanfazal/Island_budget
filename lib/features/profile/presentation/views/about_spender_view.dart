import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/profile/presentation/bottom_sheets/social_media_bottomsheet.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/gen/assets.gen.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutSpenderView extends StatelessWidget {
  const AboutSpenderView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Scaffold(
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: theme.primaryBackground,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: theme.primaryText,
            size: 24.r,
          ),
          onPressed: () => GoRouter.of(context).pop(),
        ),
        title: AppText(
          text: AppLocalizations.of(context)!.aboutIslandBudget,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            20.hb,
            Image.asset(
              Assets.pngs.spendrLogo.path,
              width: 150.r,
              height: 150.r,
              fit: BoxFit.cover,
            ),
            20.hb,
            AppText(
              text: AppLocalizations.of(context)!.islandBudget,
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: theme.primaryText,
            ),
            AppText(
              text: "Version 1.0.0.1 ${AppLocalizations.of(context)!.live}",
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: theme.secondaryText,
            ),
            Divider(color: theme.alternate),
            20.hb,
            Column(
              spacing: 20.h,
              children: [
                InkWell(
                  highlightColor: Colors.transparent,
                  splashColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  onTap: () => GoRouter.of(context).push(RoutePaths.aboutUs),
                  child: Row(
                    children: [
                      AppText(
                        text: AppLocalizations.of(context)!.aboutUs,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                        color: theme.primaryText,
                      ),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: theme.primaryText.withValues(alpha: 0.6),
                        size: 16.r,
                      )
                    ],
                  ),
                ),
                InkWell(
                  highlightColor: Colors.transparent,
                  splashColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  onTap: () =>
                      GoRouter.of(context).push(RoutePaths.privacyPolicy),
                  child: Row(
                    children: [
                      AppText(
                        text: AppLocalizations.of(context)!.privacyPolicy,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                        color: theme.primaryText,
                      ),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: theme.primaryText.withValues(alpha: 0.6),
                        size: 16.r,
                      )
                    ],
                  ),
                ),
                InkWell(
                  highlightColor: Colors.transparent,
                  splashColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  onTap: () => GoRouter.of(context).push(RoutePaths.contactUs),
                  child: Row(
                    children: [
                      AppText(
                        text: AppLocalizations.of(context)!.contactUs,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                        color: theme.primaryText,
                      ),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: theme.primaryText.withValues(alpha: 0.6),
                        size: 16.r,
                      )
                    ],
                  ),
                ),
                InkWell(
                  highlightColor: Colors.transparent,
                  splashColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  onTap: () =>
                      GoRouter.of(context).push(RoutePaths.sendFeedback),
                  child: Row(
                    children: [
                      AppText(
                        text: AppLocalizations.of(context)!.feedback,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                        color: theme.primaryText,
                      ),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: theme.primaryText.withValues(alpha: 0.6),
                        size: 16.r,
                      )
                    ],
                  ),
                ),
                InkWell(
                  highlightColor: Colors.transparent,
                  splashColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  child: Row(
                    children: [
                      AppText(
                        text: AppLocalizations.of(context)!.rateUs,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                        color: theme.primaryText,
                      ),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: theme.primaryText.withValues(alpha: 0.6),
                        size: 16.r,
                      )
                    ],
                  ),
                ),
                InkWell(
                  highlightColor: Colors.transparent,
                  splashColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  focusColor: Colors.transparent,

                  /// on tap launch to google.com
                  onTap: () => launchUrl(Uri.parse("https://google.com")),
                  child: Row(
                    children: [
                      AppText(
                        text: AppLocalizations.of(context)!.visitOurWebsite,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                        color: theme.primaryText,
                      ),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: theme.primaryText.withValues(alpha: 0.6),
                        size: 16.r,
                      )
                    ],
                  ),
                ),
                InkWell(
                  highlightColor: Colors.transparent,
                  splashColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  onTap: () {
                    showModalBottomSheet<void>(
                      context: context,
                      backgroundColor: Colors.transparent,
                      isScrollControlled: true,
                      builder: (context) => const SocialMediaBottomsheet(),
                    );
                  },
                  child: Row(
                    children: [
                      AppText(
                        text: AppLocalizations.of(context)!.followOnSocialMedia,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                        color: theme.primaryText,
                      ),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: theme.primaryText.withValues(alpha: 0.6),
                        size: 16.r,
                      )
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
