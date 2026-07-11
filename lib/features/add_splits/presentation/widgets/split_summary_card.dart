import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_splits/domain/models/split_participant_model.dart';
import 'package:spender/features/add_splits/presentation/providers/add_split_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class SplitSummaryCard extends StatelessWidget {
  const SplitSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<AddSplitProvider>(
      builder: (context, provider, child) => Container(
        width: 1.sw,
        decoration: BoxDecoration(
          color: theme.primaryBackground,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: theme.alternate),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: AppLocalizations.of(context)!.summary,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
              12.hb,
              Divider(color: theme.alternate, height: 1),
              12.hb,

              // Summary rows
              ...List.generate(provider.participants.length, (index) {
                final SplitParticipantModel p = provider.participants[index];
                if ((p.name?.isEmpty ?? true)) return const SizedBox.shrink();

                final double owes = p.owes ?? 0.0;
                final double paid = p.paid ?? 0.0;
                final double balance = paid - owes;

                return Padding(
                  padding: EdgeInsets.only(bottom: 8.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Name
                      AppText(
                        text: p.name ?? "",
                        fontSize: 14.sp,
                        color: theme.primaryText,
                      ),

                      // Balance result
                      AppText(
                        text: balance > 0
                            ? '${AppLocalizations.of(context)!.getsBack} \$${balance.toStringAsFixed(2)}'
                            : balance < 0
                                ? '${AppLocalizations.of(context)!.owes} \$${(-balance).toStringAsFixed(2)}'
                                : AppLocalizations.of(context)!.settled,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: balance > 0
                            ? const Color(0xFF10B981) // Green
                            : balance < 0
                                ? theme.error // Red
                                : theme.secondaryText, // Grey
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
