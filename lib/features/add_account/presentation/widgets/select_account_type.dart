import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/util/enums/app_enums.dart';

class SelectAccountType extends StatelessWidget {
  const SelectAccountType({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final accountTypes = AccountTypeEnum.values;
    return Column(
      children: accountTypes.map((type) {
        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: _AccountTypeCard(
            type: type,
          ),
        );
      }).toList(),
    );
  }
}

class _AccountTypeCard extends StatelessWidget {
  final AccountTypeEnum type;

  const _AccountTypeCard({
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<AddAccountProvider>(
      builder: (context, provider, child) => GestureDetector(
        onTap: () {
          provider.selectAccountType(type);
        },
        child: Container(
          padding: EdgeInsets.all(18.r),
          decoration: BoxDecoration(
            color: theme.primaryBackground,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: provider.selectedAccountType == type
                  ? theme.primary
                  : theme.alternate,
              width: 1.5.w,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                text: type.title(),
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: theme.secondaryText,
                size: 16.r,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
