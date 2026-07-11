import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_radio.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:tabler_icons/tabler_icons.dart';

class TransactionReoccurOptionWidget extends StatelessWidget {
  const TransactionReoccurOptionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<AddTransactionProvider>(
      builder: (context, provider, child) => Container(
        width: 1.sw,
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    TablerIcons.repeat,
                    color: theme.secondaryText,
                    size: 18.r,
                  ),
                  12.wb,
                  AppText(
                    text: AppLocalizations.of(context)!.repeatTransaction,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              2.hb,
              ...ReoccurOption.values.map(
                (option) => GestureDetector(
                  onTap: () => provider.selectReoccurOption(option),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(
                          text: option.title(),
                          fontSize: 13.sp,
                          color: theme.primaryText,
                          fontWeight: FontWeight.w400,
                        ),
                        AppRadio(
                          isSelected: provider.selectedReoccurOption == option,
                          onSelect: () => provider.selectReoccurOption(option),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
