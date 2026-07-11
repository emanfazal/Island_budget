import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/profile/presentation/providers/notification_setting_provider.dart';
import 'package:spender/features/profile/presentation/widgets/notification_preference_tile.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:tabler_icons/tabler_icons.dart';

class NotificationSettingView extends StatefulWidget {
  const NotificationSettingView({super.key});

  @override
  State<NotificationSettingView> createState() =>
      _NotificationSettingViewState();
}

class _NotificationSettingViewState extends State<NotificationSettingView> {
  @override
  void initState() {
    super.initState();
    final provider =
        Provider.of<NotificationSettingProvider>(context, listen: false);
    Future.delayed(const Duration(milliseconds: 100),
        () => provider.getNotificationSetting());
  }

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
          text: AppLocalizations.of(context)!.notificationsPreference,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        elevation: 0,
      ),
      body: Consumer<NotificationSettingProvider>(
        builder: (context, provider, child) => Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 5.h,
            children: [
              15.hb,
              AppText(
                text: AppLocalizations.of(context)!.general,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
              2.hb,
              NotificationPreferenceTile(
                icon: TablerIcons.gift,
                title: AppLocalizations.of(context)!.newOffer,
                subtitle:
                    AppLocalizations.of(context)!.receiveNotificationsForOffer,
                value: provider.notificationSetting.newOffer,
                onChanged: (val) {
                  provider.updateNewOffer(val);
                },
              ),
              NotificationPreferenceTile(
                icon: TablerIcons.news,
                title: AppLocalizations.of(context)!.news,
                subtitle:
                    AppLocalizations.of(context)!.receiveNotificationsForNews,
                value: provider.notificationSetting.news,
                onChanged: (val) {
                  provider.updateNews(val);
                },
              ),
              NotificationPreferenceTile(
                icon: TablerIcons.ticket,
                title: AppLocalizations.of(context)!.promotion,
                subtitle: AppLocalizations.of(context)!
                    .receiveNotificationsForPromotion,
                value: provider.notificationSetting.promotion,
                onChanged: (val) {
                  provider.updatePromotion(val);
                },
              ),
              NotificationPreferenceTile(
                icon: TablerIcons.users,
                title: AppLocalizations.of(context)!.community,
                subtitle: AppLocalizations.of(context)!
                    .receiveNotificationsForCommunity,
                value: provider.notificationSetting.community,
                onChanged: (val) {
                  provider.updateCommunity(val);
                },
              ),
              10.hb,
              AppText(
                text: AppLocalizations.of(context)!.others,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
              2.hb,
              NotificationPreferenceTile(
                icon: TablerIcons.mail,
                title: AppLocalizations.of(context)!.email,
                subtitle: AppLocalizations.of(context)!.notifiedViaEmail,
                value: provider.notificationSetting.email,
                onChanged: (val) {
                  provider.updateEmail(val);
                },
              ),
              NotificationPreferenceTile(
                icon: TablerIcons.brand_whatsapp,
                title: AppLocalizations.of(context)!.whatsapp,
                subtitle: AppLocalizations.of(context)!.notifiedViaWhatsapp,
                value: provider.notificationSetting.whatsapp,
                onChanged: (val) {
                  provider.updateWhatsapp(val);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
