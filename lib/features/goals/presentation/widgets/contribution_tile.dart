import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/functions/app_functions.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_transactions/presentation/bottomsheets/delete_transaction_bottomsheet.dart';
import 'package:spender/features/goals/domain/model/contribution_model.dart';
import 'package:spender/features/goals/presentation/providers/add_contribution_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/toast/toast.dart';
import 'package:tabler_icons/tabler_icons.dart';

class ContributionTile extends StatefulWidget {
  final ContributionModel contribution;
  final bool showBorder;

  const ContributionTile({
    required this.contribution,
    this.showBorder = true,
    super.key,
  });

  @override
  State<ContributionTile> createState() => _ContributionTileState();
}

class _ContributionTileState extends State<ContributionTile> {
  Future<void> deleteContribution() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loading(context);
      // Replace with your actual provider
      final provider =
          Provider.of<AddContributionProvider>(context, listen: false);
      await provider.deleteContribution(
          context: context, contribution: widget.contribution);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.contributionDeletedSuccessfully,
          color: theme.success);
      if (!mounted) return;
      GoRouter.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      showToast(msg: e.toString(), color: theme.error);
    } finally {
      dismissLoading();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Container(
      width: 1.sw,
      height: 70.h,
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        borderRadius: BorderRadius.circular(10.r),
        border: widget.showBorder
            ? Border.all(
                color: theme.alternate,
                width: 1.w,
              )
            : null,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        child: Row(
          children: [
            // Icon container
            Container(
              width: 44.r,
              height: 44.r,
              decoration: BoxDecoration(
                color: theme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Align(
                alignment: AlignmentDirectional.center,
                child: Icon(
                  TablerIcons.moneybag,
                  color: theme.primary,
                  size: 20.sp,
                ),
              ),
            ),
            12.wb,

            // Title and date
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: widget.contribution.note ??
                        AppLocalizations.of(context)!.contributions,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  4.hb,
                  AppText(
                    text: DateFormat("dd MMM, yyyy").format(
                        widget.contribution.date?.toDate() ?? DateTime.now()),
                    color: theme.secondaryText,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),

            // Amount
            AppText(
              text:
                  "\$${AppFunctions.formatNumber(widget.contribution.amount ?? 0)}",
              color: theme.primary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
            ),
            5.wb,

            /// delete icon
            InkWell(
              onTap: () async {
                bool repsonse = await showDeleteConfirmation(
                  context: context,
                  title: AppLocalizations.of(context)!.deleteContribution,
                  message: AppLocalizations.of(context)!
                      .deleteContributionConfirmation,
                  cancelText: AppLocalizations.of(context)!.cancel,
                  deleteText: AppLocalizations.of(context)!.delete,
                );
                if (repsonse) {
                  await deleteContribution();
                }
              },
              child: Icon(
                TablerIcons.trash,
                color: theme.error,
                size: 20.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
