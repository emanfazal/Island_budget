import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/functions/app_functions.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_splits/domain/models/split_group_model.dart';
import 'package:spender/features/add_splits/presentation/providers/add_split_provider.dart';
import 'package:spender/features/add_transactions/presentation/bottomsheets/delete_transaction_bottomsheet.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/gen/assets.gen.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/toast/toast.dart';
import 'package:tabler_icons/tabler_icons.dart';

class SplitBillCardWidget extends StatefulWidget {
  const SplitBillCardWidget({
    required this.split,
    super.key,
  });

  final SplitGroupModel split;

  @override
  State<SplitBillCardWidget> createState() => _SplitBillCardWidgetState();
}

class _SplitBillCardWidgetState extends State<SplitBillCardWidget> {
  Future<void> deleteSplit() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loading(context);
      final provider = Provider.of<AddSplitProvider>(context, listen: false);
      await provider.deleteSplit(context: context, splitId: widget.split.id!);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.splitDeletedMessage,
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

    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: Stack(
        children: [
          Container(
            width: 140.w,
            height: 460.h,
            decoration: BoxDecoration(
              color: theme.secondaryBackground,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              children: [
                // --- Top Cover Section ---
                Expanded(
                  child: Stack(
                    clipBehavior: Clip.none, // 🔑 VERY IMPORTANT

                    children: [
                      // Cover Image
                      ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12.r),
                          topRight: Radius.circular(12.r),
                        ),
                        child: Image.asset(
                          Assets.pngs.split.path,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12.r),
                            topRight: Radius.circular(12.r),
                          ),
                        ),
                      ),

                      // Overlay
                      Padding(
                        padding: EdgeInsets.all(10.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              text: widget.split.groupName ?? "",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  text: AppLocalizations.of(context)!.splitWith,
                                  fontSize: 10.sp,
                                  color: Colors.white70,
                                ),
                                6.verticalSpace,
                                Row(
                                  children: [
                                    ...widget.split.participants!
                                        .take(widget.split.participants!
                                                    .length >
                                                3
                                            ? 3
                                            : widget.split.participants!.length)
                                        .map((participant) => _buildAvatar(
                                            'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/assets-3ajpcu/assets/qfp0grg8odjp/Avatar-07.jpg')),
                                    if (widget.split.participants!.length > 3)
                                      Container(
                                        width: 22.w,
                                        height: 22.w,
                                        decoration: BoxDecoration(
                                          color: theme.primaryBackground,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: AppText(
                                            text:
                                                '+${widget.split.participants!.length - 3}',
                                            fontSize: 12.sp,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                  ].expand((w) sync* {
                                    yield w;
                                    yield SizedBox(width: 4.w);
                                  }).toList()
                                    ..removeLast(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // --- Bottom Section ---
                Container(
                  height: 40.h,
                  width: 1.sw,
                  color: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          AppText(
                            text: AppLocalizations.of(context)!.total,
                            fontSize: 10.sp,
                            color: theme.secondaryText,
                          ),
                          AppText(
                            text: AppFunctions.formatNumber(
                                widget.split.totalAmount ?? 0.0),
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                      8.horizontalSpace,
                      Container(
                        width: 20.w,
                        height: 20.w,
                        decoration: BoxDecoration(
                          color: theme.primary.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Icon(
                          Icons.south_west,
                          size: 16,
                          color: theme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Delete icon

          Positioned(
            top: 8.w,
            right: 8.w,
            child: GestureDetector(
              onTap: () async {
                bool repsonse = await showDeleteConfirmation(
                  context: context,
                  title: AppLocalizations.of(context)!.deleteSplit,
                  message:
                      AppLocalizations.of(context)!.deleteSplitConfirmation,
                  cancelText: AppLocalizations.of(context)!.cancel,
                  deleteText: AppLocalizations.of(context)!.delete,
                );
                if (repsonse) {
                  await deleteSplit();
                }
              },
              child: Container(
                width: 26.w,
                height: 26.w,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.red),
                ),
                child: Icon(
                  Icons.delete,
                  size: 14.sp,
                  color: Colors.red,
                ),
              ),
            ),
          ),
          Positioned(
            top: 8.w,
            right: 35.w,
            child: GestureDetector(
              onTap: () {
                GoRouter.of(context)
                    .push(RoutePaths.addSplit, extra: widget.split);
              },
              child: Container(
                width: 26.w,
                height: 26.w,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                  border: Border.all(color: theme.primary),
                ),
                child: Icon(
                  TablerIcons.edit,
                  size: 14.sp,
                  color: theme.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(String url) {
    return Container(
      width: 22.w,
      height: 22.w,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(shape: BoxShape.circle),
      child: Image.network(url, fit: BoxFit.cover),
    );
  }
}
