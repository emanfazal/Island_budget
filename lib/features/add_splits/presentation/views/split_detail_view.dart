import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_splits/domain/models/split_group_model.dart';
import 'package:spender/features/add_splits/domain/models/split_participant_model.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:tabler_icons/tabler_icons.dart';

class SplitDetailView extends StatefulWidget {
  final SplitGroupModel splitGroup;

  const SplitDetailView({
    required this.splitGroup,
    super.key,
  });

  @override
  State<SplitDetailView> createState() => _SplitDetailViewState();
}

class _SplitDetailViewState extends State<SplitDetailView> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Scaffold(
      backgroundColor: theme.secondaryBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: Container(
          width: 40.r,
          height: 40.r,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: theme.primaryText,
              size: 22.r,
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
        title: AppText(
          text: AppLocalizations.of(context)!.splitDetails,
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: theme.primaryText,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: [
                      24.hb,
                      // Group Info Card
                      _buildGroupInfoCard(theme),
                      24.hb,
                      // Summary Card
                      _buildSummaryCard(theme),
                      24.hb,
                      // Participants Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text: AppLocalizations.of(context)!.participants,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: theme.primaryText,
                          ),
                          AppText(
                            text:
                                '${widget.splitGroup.participants?.length ?? 0} ${AppLocalizations.of(context)!.people}',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: theme.secondaryText,
                          ),
                        ],
                      ),
                      16.hb,
                      // Participants List
                      ..._buildParticipantsList(theme),
                      20.hb,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGroupInfoCard(ThemeColors theme) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: theme.primaryBackground,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: widget.splitGroup.groupName ?? 'Unnamed Group',
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: theme.primaryText,
          ),
          12.hb,
          Row(
            children: [
              Icon(
                TablerIcons.calendar_due,
                size: 16.r,
                color: theme.secondaryText,
              ),
              8.wb,
              AppText(
                text: _formatDate(widget.splitGroup.splitDate),
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: theme.secondaryText,
              ),
            ],
          ),
          8.hb,
          Row(
            children: [
              Icon(
                TablerIcons.currency_dollar,
                size: 16.r,
                color: theme.secondaryText,
              ),
              8.wb,
              AppText(
                text:
                    '\$${widget.splitGroup.totalAmount?.toStringAsFixed(2) ?? '0.00'}',
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: theme.secondaryText,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(ThemeColors theme) {
    final totalPaid = widget.splitGroup.participants?.fold<double>(
            0, (val, participant) => val + (participant.paid ?? 0)) ??
        0;
    final totalOwes = widget.splitGroup.participants?.fold<double>(
            0, (val, participant) => val + (participant.owes ?? 0)) ??
        0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: theme.primaryBackground,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                text: AppLocalizations.of(context)!.totalPaid,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: theme.secondaryText,
              ),
              AppText(
                text: '\$${totalPaid.toStringAsFixed(2)}',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: theme.primaryText,
              ),
            ],
          ),
          12.hb,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                text: AppLocalizations.of(context)!.totalOwed,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: theme.secondaryText,
              ),
              AppText(
                text: '\$${totalOwes.toStringAsFixed(2)}',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: totalOwes > 0 ? theme.error : theme.success,
              ),
            ],
          ),
          12.hb,
          Divider(color: theme.alternate, height: 1),
          12.hb,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                text: AppLocalizations.of(context)!.balance,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: theme.primaryText,
              ),
              AppText(
                text: '\$${(totalPaid - totalOwes).toStringAsFixed(2)}',
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color:
                    (totalPaid - totalOwes) >= 0 ? theme.success : theme.error,
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildParticipantsList(ThemeColors theme) {
    if (widget.splitGroup.participants == null ||
        widget.splitGroup.participants!.isEmpty) {
      return [
        Container(
          padding: EdgeInsets.all(32.r),
          child: Column(
            children: [
              Icon(
                TablerIcons.users,
                size: 48.r,
                color: theme.secondaryText,
              ),
              16.hb,
              AppText(
                text: AppLocalizations.of(context)!.noParticipants,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: theme.secondaryText,
              ),
            ],
          ),
        ),
      ];
    }

    return widget.splitGroup.participants!.map((participant) {
      return Padding(
        padding: EdgeInsets.only(bottom: 12.h),
        child: _buildParticipantCard(participant, theme),
      );
    }).toList();
  }

  Widget _buildParticipantCard(
      SplitParticipantModel participant, ThemeColors theme) {
    final isOwes = (participant.owes ?? 0) > 0;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: theme.primaryBackground,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 50.r,
            height: 50.r,
            decoration: BoxDecoration(
              color: theme.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: AppText(
                text: participant.name?.isNotEmpty == true
                    ? participant.name![0].toUpperCase()
                    : '?',
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: theme.primary,
              ),
            ),
          ),

          SizedBox(width: 16.w),

          // Details in column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name and status in same row
                Row(
                  children: [
                    Expanded(
                      child: AppText(
                        text: participant.name ?? 'Unknown',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.primaryText,
                      ),
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: _getStatusColor(participant, theme),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: AppText(
                        text: _getStatusText(participant),
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 12.h),

                // Paid
                Row(
                  children: [
                    AppText(
                      text: '${AppLocalizations.of(context)!.paid}: ',
                      fontSize: 14.sp,
                      color: theme.secondaryText,
                    ),
                    AppText(
                      text: '\$${(participant.paid ?? 0).toStringAsFixed(2)}',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.success,
                    ),
                  ],
                ),

                SizedBox(height: 4.h),

                // Owes
                Row(
                  children: [
                    AppText(
                      text: '${AppLocalizations.of(context)!.owes}: ',
                      fontSize: 14.sp,
                      color: theme.secondaryText,
                    ),
                    AppText(
                      text: '\$${(participant.owes ?? 0).toStringAsFixed(2)}',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: isOwes ? theme.error : theme.success,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(SplitParticipantModel participant, ThemeColors theme) {
    final paid = participant.paid ?? 0;
    final owes = participant.owes ?? 0;

    if (paid == owes) {
      return theme.success; // Settled
    } else if (paid > owes) {
      return theme.primary; // Overpaid
    } else {
      return theme.error; // Owes
    }
  }

  String _getStatusText(SplitParticipantModel participant) {
    final paid = participant.paid ?? 0;
    final owes = participant.owes ?? 0;

    if (paid == owes) {
      return AppLocalizations.of(context)!.settled;
    } else if (paid > owes) {
      return AppLocalizations.of(context)!.overpaid;
    } else {
      return AppLocalizations.of(context)!.owes;
    }
  }

  String _formatDate(Timestamp? timestamp) {
    if (timestamp == null) return AppLocalizations.of(context)!.noDate;

    final date = timestamp.toDate();
    return '${date.day}/${date.month}/${date.year}';
  }
}
