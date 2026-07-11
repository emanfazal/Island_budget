import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/notifications/domain/model/notification_model.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:tabler_icons/tabler_icons.dart';

class NotificationCard extends StatelessWidget {
  final NotificationModel notification;
  const NotificationCard({required this.notification, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Container(
      width: 1.sw,
      decoration: BoxDecoration(
        color: notification.seen
            ? theme.seconderyLite
            : theme.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: notification.seen
              ? theme.alternate
              : theme.primary.withValues(alpha: 0.2),
          width: 1.h,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon Container
            Container(
              width: 40.r,
              height: 40.r,
              decoration: BoxDecoration(
                color: notification.seen
                    ? theme.alternate
                    : theme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(
                TablerIcons.bell,
                color: notification.seen ? theme.secondaryText : theme.primary,
                size: 20.r,
              ),
            ),

            12.wb,

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: AppText(
                          text: notification.title ?? "",
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: theme.primaryText,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      // Unread indicator
                      if (!notification.seen)
                        Container(
                          width: 8.r,
                          height: 8.r,
                          decoration: BoxDecoration(
                            color: theme.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),

                  4.hb,

                  AppText(
                    text: notification.body ?? "",
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: theme.secondaryText,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  8.hb,

                  // Timestamp
                  Row(
                    children: [
                      Icon(
                        TablerIcons.clock,
                        color: theme.secondaryText,
                        size: 12.r,
                      ),
                      4.wb,
                      AppText(
                        text: _formatTimestamp(
                            notification.recieveAt?.toDate() ?? DateTime.now(),
                            context),
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        color: theme.secondaryText,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTimestamp(DateTime timestamp, BuildContext context) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return AppLocalizations.of(context)!.justNow;
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ${AppLocalizations.of(context)!.ago}';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ${AppLocalizations.of(context)!.ago}';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ${AppLocalizations.of(context)!.ago}';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }
}
