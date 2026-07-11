import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/functions/app_functions.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_reminder/domain/model/reminder_model.dart';
import 'package:spender/features/add_reminder/presentation/providers/add_reminder_provider.dart';
import 'package:spender/features/add_transactions/presentation/bottomsheets/delete_transaction_bottomsheet.dart';
import 'package:spender/features/home/presentation/bottom_sheets/link_reminder_bottomsheet.dart';
import 'package:spender/features/home/presentation/dialogs/link_transaction_dialog.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/toast/toast.dart';
import 'package:tabler_icons/tabler_icons.dart';

class ReminderCardWidget extends StatefulWidget {
  final ReminderModel reminder;
  const ReminderCardWidget({
    required this.reminder,
    super.key,
  });

  @override
  State<ReminderCardWidget> createState() => _ReminderCardWidgetState();
}

class _ReminderCardWidgetState extends State<ReminderCardWidget> {
  Future<void> deleteReminder() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loading(context);
      final provider = Provider.of<AddReminderProvider>(context, listen: false);
      await provider.deleteReminder(reminderId: widget.reminder.id!);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.reminderDeletedMessage,
          color: theme.success);
      if (!mounted) return;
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

    return InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: () {},
      child: Container(
        width: 260.w,
        height: 90.h,
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: theme.alternate),
        ),
        child: Column(
          children: [
            Container(
              height: 36.h,
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              decoration: BoxDecoration(
                color: theme.secondaryBackground,
                borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 20.w,
                    height: 20.w,
                    decoration: BoxDecoration(
                      color: theme.primaryBackground,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Icon(
                      TablerIcons.receipt,
                      color: theme.info,
                      size: 12.sp,
                    ),
                  ),
                  6.w.horizontalSpace,
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text:
                              "${DateFormat("dd MMM yy").format(widget.reminder.date?.toDate() ?? DateTime.now())} ",
                          style: TextStyle(
                            color: theme.primaryText,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextSpan(
                          text:
                              "(${DateFormat("dd MMM").format(widget.reminder.date?.toDate() ?? DateTime.now())} )",
                          style: TextStyle(
                            color: theme.secondaryText,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Bottom Section
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                decoration: BoxDecoration(
                  color: theme.seconderyLite.withOpacity(0.85), // ✅ subtle light background
                  borderRadius:
                  BorderRadius.vertical(bottom: Radius.circular(12.r)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Title + Amount
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          text: widget.reminder.nameOfReminder ?? "",
                          color: theme.secondaryText,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w400,
                        ),
                        4.h.verticalSpace,
                        AppText(
                          text:
                          "\$${AppFunctions.formatNumber(widget.reminder.amount ?? 0)}",
                          color: theme.primaryText,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),

                    // Action Buttons (UNCHANGED)
                    Row(
                      children: [
                        Container(
                          width: 30.w,
                          height: 30.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: theme.primary, // green border
                              width: 1.5,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            TablerIcons.check,
                            color: theme.primary,
                            size: 14.sp,
                          ),
                        ),

                      ],
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
