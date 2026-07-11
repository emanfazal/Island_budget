import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/custom_switch.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/common/widgets/name_input_field.dart';
import 'package:spender/features/add_splits/domain/models/split_group_model.dart';
import 'package:spender/features/add_splits/presentation/providers/add_split_provider.dart';
import 'package:spender/features/add_splits/presentation/widgets/participant_card.dart';
import 'package:spender/features/add_splits/presentation/widgets/split_summary_card.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/toast/toast.dart';

import 'package:tabler_icons/tabler_icons.dart';

class AddSplitView extends StatefulWidget {
  final SplitGroupModel? split;
  const AddSplitView({super.key, this.split});

  @override
  State<AddSplitView> createState() => _AddSplitViewState();
}

class _AddSplitViewState extends State<AddSplitView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 100), () {
      if (!mounted) return;
      if (widget.split != null) {
        Provider.of<AddSplitProvider>(context, listen: false)
            .setValues(widget.split!);
      }
    });
  }

  Future<void> addSplit() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loadingWithText(context, AppLocalizations.of(context)!.addingSplit);
      final provider = Provider.of<AddSplitProvider>(context, listen: false);
      await provider.addSplit(context);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.splitAddedSuccessfully,
          color: theme.success);
      if (!mounted) return;
      GoRouter.of(context).pop();
    } on MessageException catch (e) {
      if (!mounted) return;
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
  }

  Future<void> updateSplit() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loadingWithText(context, AppLocalizations.of(context)!.updateSplitGroup);
      final provider = Provider.of<AddSplitProvider>(context, listen: false);
      await provider.updateSplit(context: context, splitId: widget.split!.id!);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.splitUpdatedSuccessfully,
          color: theme.success);
      if (!mounted) return;
      GoRouter.of(context).pop();
    } on MessageException catch (e) {
      if (!mounted) return;
      showToast(msg: e.messageEnum.message(context), color: theme.error);
    } finally {
      dismissLoading();
    }
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: theme.secondaryBackground,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          leading: Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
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
            text: AppLocalizations.of(context)!.createSplitGroup,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: theme.primaryText,
          ),
          centerTitle: true,
          elevation: 0,
        ),
        body: Consumer<AddSplitProvider>(
          builder: (context, provider, child) => Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        16.hb,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Column(
                            children: [
                              // Group Name
                              NameInputField(
                                controller: provider.groupNameController,
                                hintText:
                                    AppLocalizations.of(context)!.groupName,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return AppLocalizations.of(context)!
                                        .pleaseEnterGroupName;
                                  }
                                  return null;
                                },
                              ),
                              16.hb,
                              // Date Selection
                              Stack(
                                children: [
                                  CustomTextFormField(
                                    keyboardType: TextInputType.name,
                                    hintText: AppLocalizations.of(context)!
                                        .selectDate,
                                    controller: provider.dateController,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return AppLocalizations.of(context)!
                                            .pleaseSelectDate;
                                      }
                                      return null;
                                    },
                                    suffixIcon: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 10.w),
                                      child: Icon(
                                        TablerIcons.calendar_due,
                                        size: 18.r,
                                        color: theme.secondaryText,
                                      ),
                                    ),
                                  ),
                                  Positioned.fill(
                                    child: GestureDetector(
                                      onTap: () => provider.selectDate(context),
                                      behavior: HitTestBehavior.opaque,
                                      child: SizedBox(
                                        width: 1.sw,
                                        height: 1.sh,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              16.hb,
                              // Auto Calculate Toggle
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  AppText(
                                    text: AppLocalizations.of(context)!
                                        .autoCalculateSplit,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: theme.secondaryText,
                                  ),
                                  Transform.scale(
                                    scale: 0.8,
                                    child: CustomSwitch(
                                      value: provider.autoCalculate,
                                      onChanged: (value) {
                                        provider.toggleAutoCalculate();
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              16.hb,
                              // Total Expense
                              CustomTextFormField(
                                keyboardType: TextInputType.number,
                                controller: provider.totalAmountController,
                                hintText:
                                    AppLocalizations.of(context)!.totalExpense,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return AppLocalizations.of(context)!
                                        .pleaseEnterTotalExpense;
                                  }
                                  return null;
                                },
                                prefixIcon: Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 10.w),
                                  child: AppText(
                                    text: '\$',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: theme.primaryText,
                                  ),
                                ),
                              ),
                              24.hb,
                              // Participants Header
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  AppText(
                                    text: AppLocalizations.of(context)!
                                        .participants,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: theme.primaryText,
                                  ),
                                  Container(
                                    width: 36.r,
                                    height: 36.r,
                                    decoration: BoxDecoration(
                                      color: theme.primary,
                                      shape: BoxShape.circle,
                                    ),
                                    child: IconButton(
                                      icon: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                        size: 18.r,
                                      ),
                                      onPressed: () =>
                                          provider.addParticipant(),
                                    ),
                                  ),
                                ],
                              ),
                              16.hb,
                              // Participants List
                              ...List.generate(provider.participants.length,
                                  (index) {
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 16.h),
                                  child: ParticipantCard(
                                    participant: provider.participants[index],
                                  ),
                                );
                              }),
                              16.hb,
                              if (provider.participants.first.name != null)
                                SplitSummaryCard(),
                              10.hb,
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Bottom Action Button
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: AppFilledButton(
                      text: widget.split != null
                          ? AppLocalizations.of(context)!.updateSplitGroup
                          : AppLocalizations.of(context)!.createSplitGroup,
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          widget.split != null ? updateSplit() : addSplit();
                        }
                      })),
              20.hb,
            ],
          ),
        ),
      ),
    );
  }
}
