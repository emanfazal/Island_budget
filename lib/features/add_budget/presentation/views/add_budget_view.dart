import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_budget/domain/models/budget_model.dart';
import 'package:spender/features/add_budget/presentation/dialogs/budget_category_dialog.dart';
import 'package:spender/features/add_budget/presentation/providers/add_budget_provider.dart';
import 'package:spender/features/add_budget/presentation/widgets/budget_category_card.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/gen/assets.gen.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/toast/toast.dart';
import 'package:tabler_icons/tabler_icons.dart';

class AddBudgetView extends StatefulWidget {
  final BudgetModel? budgetModel;
  const AddBudgetView({super.key, this.budgetModel});

  @override
  State<AddBudgetView> createState() => _AddBudgetViewState();
}

class _AddBudgetViewState extends State<AddBudgetView> {
  @override
  void initState() {
    super.initState();
    final provider = Provider.of<AddBudgetProvider>(context, listen: false);
    if (widget.budgetModel != null) {
      Future.delayed(const Duration(milliseconds: 100), () {
        provider.updateBudgetModel(widget.budgetModel!);
      });
    }
    provider.updateAmountText(provider.budgetModel.amount.toString());
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> addBudget() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    final provider = Provider.of<AddBudgetProvider>(context, listen: false);

    try {
      if (provider.amountController.text.isEmpty ||
          double.tryParse(provider.amountController.text) == 0.0 ||
          double.tryParse(provider.amountController.text) == null) {
        showToast(
            msg: AppLocalizations.of(context)!.pleaseEnterBudget,
            color: theme.error);
        return;
      }
      loadingWithText(context, AppLocalizations.of(context)!.addingBudget);
      if (provider.budgetModel.categoryBudgets.any((e) => e.amount == 0.0)) {
        showToast(
            msg: AppLocalizations.of(context)!.addCategoryBudget,
            color: theme.error);
        return;
      }
      await provider.addBudget(
        context: context,
      );
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.budgetAddedSuccessfully,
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

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Consumer<AddBudgetProvider>(
        builder: (context, provider, child) => Scaffold(
          backgroundColor: theme.primaryBackground,
          appBar: AppBar(
            backgroundColor: theme.secondaryBackground,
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
              text: AppLocalizations.of(context)!.budgetPlanner,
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
                  child: Column(
                    children: [
                      24.hb,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Column(
                          children: [
                            // Header Section
                            SizedBox(
                              width: 1.sw,
                              height: 132.h,
                              child: Stack(
                                children: [
                                  // Background Image/Decoration
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: SvgPicture.asset(
                                        Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Assets.svgs.meter.path
                                            : Assets.svgs.meter2.path,
                                        width: 200.0,
                                        height: 120.0,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  // Content
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      AppText(
                                        text: AppLocalizations.of(context)!
                                            .setMonthlyBudget,
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w600,
                                        color: theme.primaryText,
                                      ),
                                      12.hb,
                                      SizedBox(
                                        width: 0.6.sw,
                                        child: AppText(
                                          text: AppLocalizations.of(context)!
                                              .budgetBenefitMessage,
                                          fontSize: 12.sp,
                                          color: theme.secondaryText,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // Overall Budget Input
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(16.r),
                              decoration: BoxDecoration(
                                color: theme.secondaryBackground,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 34.r,
                                    height: 34.r,
                                    decoration: BoxDecoration(
                                      color: theme.seconderyLite,
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: Icon(
                                      TablerIcons.ruler_measure,
                                      color: theme.secondaryText,
                                      size: 18.r,
                                    ),
                                  ),
                                  12.wb,
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        AppText(
                                          text: AppLocalizations.of(context)!
                                              .overallBudget,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: theme.secondaryText,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 150.w,
                                    child: TextFormField(
                                      readOnly: true,
                                      controller: provider.amountController,
                                      keyboardType:
                                          TextInputType.numberWithOptions(
                                              decimal: true),
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.w600,
                                        color: theme.primaryText,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: '0.00',
                                        hintStyle: TextStyle(
                                          color: theme.secondaryText,
                                          fontSize: 20.sp,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors.transparent,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.r),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: theme.primary,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.r),
                                        ),
                                        filled: true,
                                        fillColor: theme.seconderyLite,
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 12.w,
                                          vertical: 12.h,
                                        ),
                                        prefix: AppText(
                                          text: '\$',
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.w600,
                                          color: theme.primaryText,
                                        ),
                                      ),
                                      onChanged: (value) {
                                        provider.updateBudgetModel(
                                            provider.budgetModel.copyWith(
                                                amount:
                                                    double.tryParse(value)));
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            20.hb,

                            // Category Wise Budget
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(16.r),
                              decoration: BoxDecoration(
                                color: theme.secondaryBackground,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    text: AppLocalizations.of(context)!
                                        .categoryWiseBudget,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: theme.secondaryText,
                                  ),
                                  20.hb,

                                  // Budget Categories List
                                  Column(
                                    spacing: 8.h,
                                    children: [
                                      ...provider.budgetModel.categoryBudgets
                                          .map((categoryBudget) {
                                        return BudgetCategoryCard(
                                          categoryGroup:
                                              categoryBudget.categoryGroup,
                                          amount: categoryBudget.amount,
                                        );
                                      }),

                                      // Add New Category Button
                                      InkWell(
                                        onTap: () {
                                          showAddCategoryDialog(context);
                                        },
                                        child: Row(
                                          children: [
                                            Container(
                                              width: 40.r,
                                              height: 40.r,
                                              decoration: BoxDecoration(
                                                color: theme.seconderyLite,
                                                borderRadius:
                                                    BorderRadius.circular(20.r),
                                              ),
                                              child: Icon(
                                                Icons.add,
                                                color: theme.primary,
                                                size: 24.r,
                                              ),
                                            ),
                                            12.wb,
                                            Expanded(
                                              child: AppText(
                                                text: AppLocalizations.of(
                                                        context)!
                                                    .addNewCategory,
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                                color: theme.primary,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            20.hb,
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom Action Button
              Container(
                width: 1.sw,
                height: 86.h,
                decoration: BoxDecoration(
                  color: theme.secondaryBackground,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12.r),
                    topRight: Radius.circular(12.r),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(14.r),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: AppFilledButton(
                          text: AppLocalizations.of(context)!.setBudget,
                          onTap: () {
                            addBudget();
                          },
                        ),
                      ),
                    ],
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
