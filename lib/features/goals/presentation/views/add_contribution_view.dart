import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/goals/domain/model/goal_model.dart';
import 'package:spender/features/goals/presentation/providers/add_contribution_provider.dart';
import 'package:spender/features/goals/presentation/widgets/contribution_account_selection_widget.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/toast/toast.dart';
import 'package:tabler_icons/tabler_icons.dart';

class AddContributionView extends StatefulWidget {
  final GoalModel goal;

  const AddContributionView({required this.goal, super.key});

  @override
  State<AddContributionView> createState() => _AddContributionViewState();
}

class _AddContributionViewState extends State<AddContributionView> {
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    final provider =
        Provider.of<AddContributionProvider>(context, listen: false);
    final addAccountProvider =
        Provider.of<AddAccountProvider>(context, listen: false);
    Future.delayed(const Duration(milliseconds: 100), () {
      if (!mounted) return;
      provider.selectAccount(addAccountProvider.accounts.first);
    });
  }

  Future<void> addContribution() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loadingWithText(
          context, AppLocalizations.of(context)!.addingContribution);
      final provider =
          Provider.of<AddContributionProvider>(context, listen: false);
      if (provider.selectedAccount == null) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseSelectAccount,
            color: theme.error);
        return;
      }

      if (provider.selectedDate == null) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseSelectDate,
            color: theme.error);
        return;
      }

      // if (provider.selectedReminder == null) {
      //   showToast(msg: "Please select a time", color: theme.error);
      //   return;
      // }
      await provider.addContribution(context, widget.goal);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.contributionAddedSuccessfully,
          color: theme.success);
      if (!mounted) return;
      GoRouter.of(context).pop();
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

    return Consumer<AddContributionProvider>(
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
                text: AppLocalizations.of(context)!.addContribution,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: theme.primaryText,
              ),
              centerTitle: true,
              elevation: 0,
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
                            ContributionAccountSelectionWidget(),
                            10.hb,

                            /// Goal Name
                            CustomTextFormField(
                              keyboardType: TextInputType.number,
                              controller: provider.amountController,
                              hintText: AppLocalizations.of(context)!.amount,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppLocalizations.of(context)!
                                      .pleaseEnterAmount;
                                }
                                return null;
                              },
                            ),

                            16.hb,

                            /// Date
                            Stack(
                              children: [
                                CustomTextFormField(
                                  keyboardType: TextInputType.none,
                                  controller: provider.dateController,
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
                                    onTap: () => provider.selectDate(context),
                                    behavior: HitTestBehavior.opaque,
                                  ),
                                )
                              ],
                            ),
                            16.hb,
                            CustomTextFormField(
                              keyboardType: TextInputType.text,
                              controller: provider.noteController,
                              hintText: AppLocalizations.of(context)!.note,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppLocalizations.of(context)!
                                      .pleaseEnterNote;
                                }
                                return null;
                              },
                            ),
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
                      text: AppLocalizations.of(context)!.save,
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          addContribution();
                        }
                      }),
                ),
                20.hb,
              ],
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
            floatingActionButton: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: EdgeInsets.only(bottom: 50.h),
                  child: FloatingActionButton(
                    backgroundColor: theme.primary,
                    child: Icon(
                      TablerIcons.eye,
                      color: theme.primaryText,
                    ),
                    onPressed: () {
                      GoRouter.of(context).push(RoutePaths.allContribution,
                          extra: widget.goal.id!);
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
