import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/add_account/presentation/widgets/account_detail_form.dart';
import 'package:spender/features/add_account/presentation/widgets/account_steps_indicator.dart';
import 'package:spender/features/add_account/presentation/widgets/select_account_bank.dart';
import 'package:spender/features/add_account/presentation/widgets/select_account_category.dart';
import 'package:spender/features/add_account/presentation/widgets/select_account_type.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/l10n/app_localizations.dart';

class AddAccountView extends StatefulWidget {
  final AccountModel? account;
  const AddAccountView({super.key, this.account});

  @override
  State<AddAccountView> createState() => _AddAccountViewState();
}

class _AddAccountViewState extends State<AddAccountView> {
  String getStepTitle() {
    final provider = Provider.of<AddAccountProvider>(context);
    switch (provider.currentStep) {
      case 1:
        return AppLocalizations.of(context)!.chooseAccountCategory;
      case 2:
        return AppLocalizations.of(context)!.selectInstitution;
      case 3:
        return AppLocalizations.of(context)!.chooseAccountType;
      case 4:
        return AppLocalizations.of(context)!.addAccountDetails;
      default:
        return AppLocalizations.of(context)!.addNewAccount;
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.account != null) {
      Provider.of<AddAccountProvider>(context, listen: false)
          .setValues(widget.account!);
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
      child: Consumer<AddAccountProvider>(
        builder: (context, provider, child) => Scaffold(
          backgroundColor: theme.secondaryBackground,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            automaticallyImplyLeading: false,
            leading: Container(
              width: 54.r,
              height: 54.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: Icon(
                  Icons.arrow_back_rounded,
                  color: theme.primaryText,
                  size: 24.r,
                ),
                onPressed: () => provider.goToPreviousStep(context),
              ),
            ),
            title: AppText(
              text: getStepTitle(),
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: theme.primaryText,
            ),
            centerTitle: true,
            elevation: 0,
          ),
          body: SafeArea(
            child: Stack(
              alignment: AlignmentDirectional.topCenter,
              children: [
                SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w)
                        .copyWith(bottom: 100.h),
                    child: Column(
                      children: [
                        AccountStepsIndicator(
                          currentStep: provider.currentStep,
                          totalSteps: 4,
                        ),
                        24.hb,
                        _buildCurrentStep(theme),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentStep(ThemeColors theme) {
    final provider = Provider.of<AddAccountProvider>(context);
    switch (provider.currentStep) {
      case 1:
        return SelectAccountCategory();
      case 2:
        return SelectAccountBank();
      case 3:
        return SelectAccountType();
      case 4:
        return AccountDetailForm(account: widget.account);
      default:
        return const SizedBox();
    }
  }
}
