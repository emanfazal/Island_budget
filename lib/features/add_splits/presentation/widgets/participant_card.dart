import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/common/widgets/name_input_field.dart';
import 'package:spender/features/add_splits/domain/models/split_participant_model.dart';
import 'package:spender/features/add_splits/presentation/providers/add_split_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:tabler_icons/tabler_icons.dart';

class ParticipantCard extends StatelessWidget {
  final SplitParticipantModel participant;

  const ParticipantCard({
    required this.participant,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Consumer<AddSplitProvider>(
      builder: (context, provider, child) => Container(
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: theme.alternate),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 5.r, horizontal: 10.r),
          child: Row(
            children: [
              // Avatar
              Container(
                width: 60.r,
                height: 60.r,
                decoration: BoxDecoration(
                  color: theme.alternate,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  TablerIcons.user,
                  color: theme.secondaryText,
                  size: 20.r,
                ),
              ),

              12.wb,

              // Inputs
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NameInputField(
                      controller: provider.nameControllers[participant.id! - 1],
                      hintText: AppLocalizations.of(context)!.name,
                      onChanged: (value) {
                        provider.updateParticipant(
                            participant.copyWith(name: value));
                      },
                      validator: (value) {
                        if (value?.isEmpty ?? false) {
                          return AppLocalizations.of(context)!.pleaseEnterName;
                        }
                        return null;
                      },
                    ),
                    5.hb,
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextFormField(
                            controller:
                                provider.paidControllers[participant.id! - 1],
                            keyboardType: TextInputType.number,
                            hintText: AppLocalizations.of(context)!.amount,
                            onChanged: (value) {
                              provider.updateParticipant(participant.copyWith(
                                  paid: double.tryParse(value ?? "")));
                            },
                            validator: (v) {
                              if (v?.isEmpty ?? false) {
                                return AppLocalizations.of(context)!
                                    .pleaseEnterAmount;
                              }
                              if (double.tryParse(v ?? "") == null) {
                                return AppLocalizations.of(context)!
                                    .enterValidAmount;
                              }
                              return null;
                            },
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(left: 10.w),
                              child: AppText(
                                text: '\$',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: theme.primaryText,
                              ),
                            ),
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(right: 10.w),
                              child: AppText(
                                text: AppLocalizations.of(context)!.paid,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w400,
                                color: theme.secondaryText,
                              ),
                            ),
                          ),
                        ),
                        5.wb,
                        Expanded(
                          child: CustomTextFormField(
                            controller:
                                provider.owesControllers[participant.id! - 1],
                            keyboardType: TextInputType.number,
                            hintText: AppLocalizations.of(context)!.amount,
                            onChanged: (value) {
                              provider.updateParticipant(participant.copyWith(
                                  owes: double.tryParse(value ?? "")));
                            },
                            validator: (v) {
                              if (v?.isEmpty ?? false) {
                                return AppLocalizations.of(context)!
                                    .pleaseEnterAmount;
                              }
                              if (double.tryParse(v ?? "") == null) {
                                return AppLocalizations.of(context)!
                                    .enterValidAmount;
                              }
                              return null;
                            },
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(left: 10.w),
                              child: AppText(
                                text: '\$',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: theme.primaryText,
                              ),
                            ),
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(right: 10.w),
                              child: AppText(
                                text: AppLocalizations.of(context)!.owes,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w400,
                                color: theme.secondaryText,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Delete button
              if (provider.participants.length > 1)
                Padding(
                  padding: EdgeInsets.only(left: 8.w),
                  child: Container(
                    width: 36.r,
                    height: 36.r,
                    decoration: BoxDecoration(
                      color: theme.error.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.delete_outline,
                        color: theme.error,
                        size: 18.r,
                      ),
                      onPressed: () {
                        provider.removeParticipant(participant.id!);
                      },
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
