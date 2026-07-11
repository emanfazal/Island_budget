import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/notifications/domain/model/notification_model.dart';
import 'package:spender/features/notifications/presentation/providers/notification_provider.dart';
import 'package:spender/features/notifications/presentation/widgets/notification_card.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/toast/toast.dart';

class NotificationView extends StatefulWidget {
  const NotificationView({super.key});

  @override
  State<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends State<NotificationView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(
        const Duration(milliseconds: 100), () => _getNotifications());
  }

  Future<void> _getNotifications() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loading(context);
      final notificationProvider =
          Provider.of<NotificationProvider>(context, listen: false);
      await notificationProvider.getNotifications();
    } on MessageException catch (e) {
      if (!mounted) return;
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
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
          text: AppLocalizations.of(context)!.notifications,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        actions: [
          Padding(
            padding: EdgeInsets.all(8.r),
            child: IconButton(
              onPressed: () {
                GoRouter.of(context).push(RoutePaths.notificationSetting);
              },
              style: IconButton.styleFrom(
                backgroundColor: theme.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  side: BorderSide(color: theme.alternate),
                ),
                padding: EdgeInsets.all(8.r),
              ),
              icon: Icon(
                Icons.settings_outlined,
                color: theme.primaryText,
                size: 20.r,
              ),
            ),
          ),
        ],
        elevation: 0,
      ),
      body: Consumer<NotificationProvider>(
        builder: (context, provider, child) {
          // Check if all sections are empty
          final bool allEmpty = provider.todayNotifications.isEmpty &&
              provider.yesterdayNotifications.isEmpty &&
              provider.olderNotifications.isEmpty;

          if (allEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.notifications_off_outlined,
                    size: 64.r,
                    color: theme.secondaryText,
                  ),
                  16.hb,
                  AppText(
                    text: AppLocalizations.of(context)!.noNotifications,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: theme.secondaryText,
                  ),
                ],
              ),
            );
          }

          return SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    16.hb,
                    if (provider.todayNotifications.isNotEmpty)
                      _buildNotificationSection(context,
                          title: AppLocalizations.of(context)!.today,
                          notifications: provider.todayNotifications),
                    if (provider.yesterdayNotifications.isNotEmpty)
                      _buildNotificationSection(context,
                          title: AppLocalizations.of(context)!.yesterday,
                          notifications: provider.yesterdayNotifications),
                    if (provider.olderNotifications.isNotEmpty)
                      _buildNotificationSection(context,
                          title: AppLocalizations.of(context)!.older,
                          notifications: provider.olderNotifications),
                    24.hb,
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNotificationSection(
    BuildContext context, {
    required String title,
    required List<NotificationModel> notifications,
  }) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: theme.alternate.withValues(alpha: 0.3),
                width: 1.h,
              ),
            ),
          ),
          child: AppText(
            text: title,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: theme.primaryText,
          ),
        ),
        12.hb,
        Column(
          children: notifications
              .map((notification) => Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: NotificationCard(notification: notification),
                  ))
              .toList(),
        ),
        24.hb,
      ],
    );
  }
}
