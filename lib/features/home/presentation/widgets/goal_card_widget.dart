import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_transactions/presentation/bottomsheets/delete_transaction_bottomsheet.dart';
import 'package:spender/features/goals/domain/model/goal_model.dart';
import 'package:spender/features/goals/presentation/providers/goal_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/toast/toast.dart';
import 'package:tabler_icons/tabler_icons.dart';

class GoalCardWidget extends StatefulWidget {
  final GoalModel goal;
  const GoalCardWidget({
    required this.goal,
    super.key,
    this.width,
  });

  final double? width;

  @override
  State<GoalCardWidget> createState() => _GoalCardWidgetState();
}

class _GoalCardWidgetState extends State<GoalCardWidget> {
  Future<void> deleteGoal() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loading(context);
      final provider = Provider.of<GoalProvider>(context, listen: false);
      await provider.deleteGoal(goalId: widget.goal.id!);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.goalDeletedSuccessfully,
          color: theme.success);
      if (!mounted) return;
    } on MessageException catch (e) {
      if (!mounted) return;
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
  }

  double get progress => widget.goal.targetAmount == 0
      ? 0
      : ((widget.goal.currentAmount ?? 0) / widget.goal.targetAmount!)
          .clamp(0, 1);

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Container(
      width: widget.width?.w,
      height: 110.h,
      decoration: BoxDecoration(
        color: theme.seconderyLite,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: theme.alternate),
      ),
      child: Row(
        children: [
          /// LEFT PANEL
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.r),
              bottomLeft: Radius.circular(10.r),
            ),
            child: Container(
              width: 130.w,
              height: 1.sh,
              decoration: BoxDecoration(
                color: widget.goal.color?.withValues(alpha: 0.9),
              ),
              child: Stack(
                children: [
                  Container(
                    width: 18.w,
                    height: 1.h,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 25.r,
                          color: widget.goal.color ?? Colors.transparent,
                          offset: Offset(0, 2.h),
                          spreadRadius: 25.r,
                        ),
                      ],
                    ),
                  ),
                  BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10.w, sigmaY: 10.h),
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// ICON
                          Container(
                            width: 32.r,
                            height: 32.r,
                            decoration: BoxDecoration(
                              color: theme.secondaryBackground,
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: Center(
                              child: AppText(
                                text: widget.goal.icon ?? "",
                                fontSize: 18.sp,
                              ),
                            ),
                          ),

                          /// GOAL NAME
                          AppText(
                            text: widget.goal.name ?? "",
                            color: theme.primaryText,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// RIGHT CONTENT
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  /// AMOUNT
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      AppText(
                        text:
                            '${widget.goal.currentAmount?.toStringAsFixed(0)} / ${widget.goal.targetAmount?.toStringAsFixed(0)}',
                        color: theme.primaryText,
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
                      ),
                      4.wb,
                      Icon(
                        TablerIcons.target,
                        color: progress >= 1 ? theme.success : theme.primary,
                        size: 18.sp,
                      ),
                    ],
                  ),

                  /// ACTIONS
                  Row(
                    children: [
                      InkWell(
                        splashColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () {
                          GoRouter.of(context)
                              .push(RoutePaths.addGoal, extra: widget.goal);
                        },
                        child: Container(
                          width: 28.r,
                          height: 28.r,
                          margin: EdgeInsets.only(right: 8.w),
                          decoration: BoxDecoration(
                            color: theme.seconderyLite,
                            shape: BoxShape.circle,
                            border: Border.all(color: theme.alternate),
                          ),
                          child: Icon(
                            TablerIcons.edit,
                            size: 14.sp,
                            color: theme.primary,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          bool repsonse = await showDeleteConfirmation(
                            context: context,
                            title: AppLocalizations.of(context)!.deleteGoal,
                            message: AppLocalizations.of(context)!
                                .deleteAccountConfirmation,
                            cancelText: AppLocalizations.of(context)!.cancel,
                            deleteText: AppLocalizations.of(context)!.delete,
                          );
                          if (repsonse) {
                            await deleteGoal();
                          }
                        },
                        child: Container(
                          width: 28.r,
                          height: 28.r,
                          margin: EdgeInsets.only(right: 8.w),
                          decoration: BoxDecoration(
                            color: theme.seconderyLite,
                            shape: BoxShape.circle,
                            border: Border.all(color: theme.alternate),
                          ),
                          child: Icon(
                            TablerIcons.trash,
                            size: 14.sp,
                            color: theme.error,
                          ),
                        ),
                      ),
                    ],
                  ),

                  /// PROGRESS + DATE
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// PROGRESS BAR
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6.r),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 6.h,
                          backgroundColor: theme.alternate,
                          valueColor: AlwaysStoppedAnimation<Color>(
                              widget.goal.color ?? theme.primary),
                        ),
                      ),
                      6.hb,
                      Row(
                        children: [
                          AppText(
                            text: DateFormat("dd MMM").format(
                                widget.goal.createdAt?.toDate() ??
                                    DateTime.now()),
                            color: theme.secondaryText,
                            fontSize: 11.sp,
                          ),
                          4.wb,
                          Container(
                            width: 4.r,
                            height: 4.r,
                            decoration: BoxDecoration(
                              color: theme.secondaryText,
                              borderRadius: BorderRadius.circular(5.r),
                            ),
                          ),
                          4.wb,
                          AppText(
                            text: '${(progress * 100).toStringAsFixed(0)}%',
                            color: theme.secondaryText,
                            fontSize: 11.sp,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
