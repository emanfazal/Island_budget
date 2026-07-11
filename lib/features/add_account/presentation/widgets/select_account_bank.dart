import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/gen/assets.gen.dart';
import 'package:spender/util/enums/app_enums.dart';

class SelectAccountBank extends StatelessWidget {
  const SelectAccountBank({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AddAccountProvider>(
      builder: (context, provider, child) {
        final institutions =
            provider.selectedCategory == AccountCategoryEnum.digital
                ? DigitalWalletEnum.values
                : BankAccountEnum.values;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
          ),
          itemCount: institutions.length,
          itemBuilder: (context, index) {
            final institution = institutions[index];
            return _InstitutionCard(
              institution: institution,
              isDigitalWallet:
                  provider.selectedCategory == AccountCategoryEnum.digital,
            );
          },
        );
      },
    );
  }
}

class _InstitutionCard extends StatelessWidget {
  final dynamic institution; // Can be DigitalWalletEnum or BankAccountEnum
  final bool isDigitalWallet;

  const _InstitutionCard({
    required this.institution,
    required this.isDigitalWallet,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final title = _getInstitutionTitle();

    return Consumer<AddAccountProvider>(
      builder: (context, provider, child) => GestureDetector(
        onTap: () {
          if (isDigitalWallet) {
            provider.selectDigitalWallet(institution);
          } else {
            provider.selectBankAccount(institution);
          }
        },
        child: Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: theme.primaryBackground,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: (isDigitalWallet &&
                          provider.selectedDigitalWallet == institution) ||
                      (!isDigitalWallet &&
                          provider.selectedBankAccount == institution)
                  ? theme.primary
                  : theme.alternate,
              width: 1.5.w,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Institution Icon
              SizedBox(
                width: 100.r,
                height: 80.r,
                child: Image.asset(
                  Assets.pngs.spendrLogo.path,
                  width: 100.r,
                  height: 80.r,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return _buildPlaceholderIcon(theme);
                  },
                ),
              ),
              12.hb,
              AppText(
                text: title,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.center,
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getInstitutionTitle() {
    if (isDigitalWallet) {
      return (institution as DigitalWalletEnum).title();
    } else {
      return (institution as BankAccountEnum).title();
    }
  }

  Widget _buildPlaceholderIcon(ThemeColors theme) {
    return Icon(
      isDigitalWallet ? Icons.account_balance_wallet : Icons.account_balance,
      color: theme.secondaryText,
      size: 40.r,
    );
  }
}
