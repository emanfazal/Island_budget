import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/common/widgets/name_input_field.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/toast/toast.dart';

class AccountDetailForm extends StatefulWidget {
  final AccountModel? account;
  const AccountDetailForm({required this.account, super.key});

  @override
  State<AccountDetailForm> createState() => _AccountDetailFormState();
}

class _AccountDetailFormState extends State<AccountDetailForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nicknameController = TextEditingController();
  final TextEditingController _accountNumberController =
      TextEditingController();
  final TextEditingController _balanceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.account != null) {
      _nicknameController.text = widget.account!.nickName ?? '';
      _accountNumberController.text = widget.account!.number ?? '';
      _balanceController.text = widget.account!.balance.toString();
    }
  }

  Future<void> addAccount() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loadingWithText(context, AppLocalizations.of(context)!.addingAccount);
      final provider = Provider.of<AddAccountProvider>(context, listen: false);
      await provider.addAccount(
        name: _nicknameController.text,
        number: _accountNumberController.text,
        balance: _balanceController.text,
      );
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.accountAddedSuccessfully,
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

  Future<void> updateAccount() async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      loadingWithText(context, AppLocalizations.of(context)!.updateAccount);
      final provider = Provider.of<AddAccountProvider>(context, listen: false);
      final updatedAccount = AccountModel(
        id: widget.account!.id,
        nickName: _nicknameController.text,
        number: _accountNumberController.text,
        balance: double.tryParse(_balanceController.text),
        createdAt: widget.account!.createdAt,
        userId: widget.account!.userId,
        category: provider.selectedCategory,
        bankAccount: provider.selectedBankAccount,
        digitalWallet: provider.selectedDigitalWallet,
        accountType: provider.selectedAccountType,
      );
      await provider.updateAccount(account: updatedAccount);
      if (!mounted) return;
      showToast(
          msg: AppLocalizations.of(context)!.accountUpdatedSuccessfully,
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

    return Consumer<AddAccountProvider>(
      builder: (context, provider, child) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Account summary
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: theme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: AppLocalizations.of(context)!.accountSummary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
                8.hb,
                _buildSummaryRow(AppLocalizations.of(context)!.category,
                    provider.selectedCategory?.title() ?? ""),
                _buildSummaryRow(
                    AppLocalizations.of(context)!.institution,
                    provider.selectedBankAccount?.title() ??
                        provider.selectedDigitalWallet?.title() ??
                        ""),
                _buildSummaryRow(AppLocalizations.of(context)!.type,
                    provider.selectedAccountType?.title() ?? ""),
              ],
            ),
          ),

          16.hb,

          /// Disclaimer
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: theme.secondary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: AppText(
              text: AppLocalizations.of(context)!.accountDisclaimer,
              fontSize: 11.sp,
              color: theme.secondaryText,
            ),
          ),

          24.hb,

          /// Form fields
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NameInputField(
                  hintText: AppLocalizations.of(context)!.enterNickname,
                  controller: _nicknameController,
                ),

                16.hb,

                CustomTextFormField(
                  keyboardType: TextInputType.number,
                  controller: _accountNumberController,
                  hintText: AppLocalizations.of(context)!.accountNumber,
                  validator: (v) {
                    if (v?.isEmpty ?? true) {
                      return AppLocalizations.of(context)!
                          .accountNumberRequired;
                    }
                    return null;
                  },
                ),

                /// Helper text under account number
                6.hb,
                AppText(
                  text: AppLocalizations.of(context)!.startingBalanceHint,
                  fontSize: 10.sp,
                  color: theme.secondaryText,
                ),

                16.hb,

                CustomTextFormField(
                  keyboardType: TextInputType.number,
                  controller: _balanceController,
                  hintText: '\$0.00',
                  title: AppLocalizations.of(context)!.startingBalanceOptional,
                ),

                150.hb,

                AppFilledButton(
                  text: widget.account != null
                      ? AppLocalizations.of(context)!.updateAccount
                      : AppLocalizations.of(context)!.saveAccount,
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      widget.account != null ? updateAccount() : addAccount();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText(
            text: label,
            fontSize: 11.sp,
            color: theme.secondaryText,
          ),
          AppText(
            text: value,
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    _accountNumberController.dispose();
    _balanceController.dispose();
    super.dispose();
  }
}
