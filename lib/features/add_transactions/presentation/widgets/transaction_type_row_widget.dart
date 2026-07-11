import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/util/enums/app_enums.dart';

class TransactionTypeRowWidget extends StatelessWidget {
  const TransactionTypeRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AddTransactionProvider>(
      builder: (context, transactionProvider, child) => SizedBox(
        height: 30.h,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          children: TransactionTypeEnum.values.map((type) {
            return Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: InkWell(
                onTap: () => transactionProvider.setTransactionType(type),
                child: _SelectorWidget(
                  title: type.title(),
                  isSelelcted: transactionProvider.isSelectedType(type),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _SelectorWidget extends StatelessWidget {
  final String title;
  final bool isSelelcted;

  const _SelectorWidget({required this.title, required this.isSelelcted});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Container(
      height: 30.h,
      decoration: BoxDecoration(
        color: isSelelcted ? theme.primary : theme.alternate,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Row(
          children: [
            AppText(
              text: title,
              fontSize: 13.sp,
              fontWeight: FontWeight.w400,
              color: isSelelcted ? Colors.white : theme.secondaryText,
            ),
          ],
        ),
      ),
    );
  }
}
