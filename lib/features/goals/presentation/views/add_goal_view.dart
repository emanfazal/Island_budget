import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/common/widgets/name_input_field.dart';
import 'package:spender/features/goals/domain/model/goal_model.dart';
import 'package:spender/features/goals/presentation/providers/goal_provider.dart';
import 'package:spender/features/goals/presentation/widgets/goal_type_widget.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/toast/toast.dart';
import 'package:tabler_icons/tabler_icons.dart';

class AddGoalView extends StatefulWidget {
  final GoalModel? goal; // optional: for editing

  const AddGoalView({super.key, this.goal});

  @override
  State<AddGoalView> createState() => _AddGoalViewState();
}

class _AddGoalViewState extends State<AddGoalView> {
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<GoalProvider>(context, listen: false);

    // If editing, populate form
    if (widget.goal != null) {
      final goal = provider.goals.firstWhere((g) => g.id == widget.goal?.id);
      provider.setValues(goal);
    }
  }

  Future<void> addGoal() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loadingWithText(context, AppLocalizations.of(context)!.addingGoal);
      final provider = Provider.of<GoalProvider>(context, listen: false);
      await provider.addGoal(context);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.goalAddedSuccessfully,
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

  Future<void> updateGoal() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loadingWithText(context, AppLocalizations.of(context)!.updatingGoal);
      final provider = Provider.of<GoalProvider>(context, listen: false);
      await provider.updateGoal(context: context, value: widget.goal!);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.goalUpdatedSuccessfully,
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

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<GoalProvider>(
      builder: (context, provider, child) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            backgroundColor: theme.secondaryBackground,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              automaticallyImplyLeading: false,
              leading: IconButton(
                icon: Icon(Icons.arrow_back,
                    color: theme.primaryText, size: 22.r),
                onPressed: () => Navigator.of(context).pop(),
              ),
              title: AppText(
                text: widget.goal == null
                    ? AppLocalizations.of(context)!.createGoal
                    : AppLocalizations.of(context)!.editGoal,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: theme.primaryText,
              ),
              centerTitle: true,
              elevation: 0,
              actions: [
                widget.goal != null
                    ? IconButton(
                        icon: Icon(
                          TablerIcons.plus,
                          color: theme.primary,
                        ),
                        onPressed: () {
                          GoRouter.of(context).push(RoutePaths.addContribution,
                              extra: widget.goal);
                        },
                      )
                    : SizedBox.shrink(),
              ],
            ),
            body: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Column(
                          children: [
                            16.hb,
                            GoalTypeWidget(),
                            10.hb,

                            /// Goal Name
                            NameInputField(
                              controller: provider.goalNameController,
                              hintText: AppLocalizations.of(context)!.goalName,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppLocalizations.of(context)!
                                      .pleaseEnterGoalName;
                                }
                                return null;
                              },
                            ),

                            16.hb,

                            /// Target Amount
                            CustomTextFormField(
                              keyboardType: TextInputType.number,
                              controller: provider.targetAmountController,
                              hintText:
                                  AppLocalizations.of(context)!.targetAmount,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppLocalizations.of(context)!
                                      .pleaseEnterTargetAmount;
                                }
                                return null;
                              },
                              prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10.w),
                                child: AppText(
                                  text: '\$',
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: theme.primaryText,
                                ),
                              ),
                            ),

                            16.hb,

                            /// Initial Amount
                            CustomTextFormField(
                              keyboardType: TextInputType.number,
                              controller: provider.currentAmountController,
                              hintText: AppLocalizations.of(context)!
                                  .initialAmountOptional,
                              prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10.w),
                                child: AppText(
                                  text: '\$',
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: theme.primaryText,
                                ),
                              ),
                            ),

                            16.hb,

                            /// Start Date
                            Stack(
                              children: [
                                CustomTextFormField(
                                  keyboardType: TextInputType.none,
                                  controller: provider.startDateController,
                                  hintText: AppLocalizations.of(context)!.date,
                                  readOnly: true,
                                  suffixIcon: Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10.w),
                                    child: Icon(
                                      TablerIcons.calendar,
                                      size: 18.r,
                                      color: theme.secondaryText,
                                    ),
                                  ),
                                ),
                                Positioned.fill(
                                  child: GestureDetector(
                                    onTap: () => provider.selectDate(context,
                                        isStartDate: true),
                                    behavior: HitTestBehavior.opaque,
                                  ),
                                )
                              ],
                            ),

                            16.hb,

                            /// Target Date
                            Stack(
                              children: [
                                CustomTextFormField(
                                  controller: provider.targetDateController,
                                  hintText: AppLocalizations.of(context)!
                                      .targetDateOptional,
                                  readOnly: true,
                                  suffixIcon: Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10.w),
                                    child: Icon(
                                      TablerIcons.flag,
                                      size: 18.r,
                                      color: theme.secondaryText,
                                    ),
                                  ),
                                  keyboardType: TextInputType.none,
                                ),
                                Positioned.fill(
                                  child: GestureDetector(
                                    onTap: () => provider.selectDate(context,
                                        isStartDate: false),
                                    behavior: HitTestBehavior.opaque,
                                  ),
                                )
                              ],
                            ),

                            16.hb,

                            /// Icon & Color
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppText(
                                  text:
                                      AppLocalizations.of(context)!.appearance,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  color: theme.primaryText,
                                ),
                                Row(
                                  children: [
                                    DropdownButton<String>(
                                      value: provider.icon,
                                      items: const [
                                        DropdownMenuItem(
                                            value: '🎯', child: Text('🎯')),
                                        DropdownMenuItem(
                                            value: '🏖️', child: Text('🏖️')),
                                        DropdownMenuItem(
                                            value: '🚗', child: Text('🚗')),
                                        DropdownMenuItem(
                                            value: '🏠', child: Text('🏠')),
                                      ],
                                      onChanged: (v) => provider.setIcon(v!),
                                    ),
                                    12.wb,
                                    CircleAvatar(
                                      radius: 14.r,
                                      backgroundColor: provider.color,
                                    ),
                                    IconButton(
                                      icon: Icon(Icons.color_lens, size: 18.r),
                                      onPressed: () => provider.toggleColor(),
                                    )
                                  ],
                                )
                              ],
                            ),

                            20.hb,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                /// Bottom Button
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: AppFilledButton(
                      text: widget.goal == null
                          ? AppLocalizations.of(context)!.createGoal
                          : AppLocalizations.of(context)!.updateGoal,
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          widget.goal == null ? addGoal() : updateGoal();
                        }
                      }),
                ),
                20.hb,
              ],
            ),
          ),
        );
      },
    );
  }
}
