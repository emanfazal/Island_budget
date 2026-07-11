import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/functions/app_functions.dart';
import 'package:spender/common/widgets/app_glowing_container.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/home/presentation/widgets/account_card_widget.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';

class TransactionDetailView extends StatelessWidget {
  final TransactionModel? transaction;

  const TransactionDetailView({
    required this.transaction,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

    // Ensure that the transaction is not null
    if (transaction == null) {
      // If the transaction is null, return an error screen or fallback UI
      return Scaffold(
        backgroundColor: theme.primaryBackground,
        appBar: AppBar(
          backgroundColor: theme.primaryBackground,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: theme.primaryText),
            onPressed: () => Navigator.pop(context),
          ),
          title: AppText(
            text: AppLocalizations.of(context)!.transactionDetails,
            color: theme.primaryText,
            fontSize: 18.sp,
          ),
        ),
        body: Center(
          child: AppText(
            // text: AppLocalizations.of(context)!.transactionNotFound, // Display message if transaction is null
            fontSize: 16.sp,
            color: theme.primaryText, text: '',
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: theme.primaryBackground,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.primaryText),
          onPressed: () => Navigator.pop(context),
        ),
        title: AppText(
          text: AppLocalizations.of(context)!.transactionDetails,
          color: theme.primaryText,
          fontSize: 18.sp,
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          // Amount Card
          _buildAmountCard(context, theme),

          SizedBox(height: 20.h),

          // Details Card
          _buildDetailsCard(context, theme, dateFormat),

          SizedBox(height: 20.h),
          AppText(
            text: AppLocalizations.of(context)!.account,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
          5.hb,
          Consumer<AddAccountProvider>(
            builder: (context, provider, child) => AccountsCardWidget(
              account: provider.accounts.firstWhere(
                    (element) => element.id == transaction!.accountId,
                orElse: () => AccountModel(), // Handle missing account case
              ),
            ),
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }

  Widget _buildAmountCard(BuildContext context, ThemeColors theme) {
    final isIncome = transaction?.transactionType == TransactionTypeEnum.income;

    return AppGlowingContainer(
      glowColor: theme.primary,
      backgroundColor: theme.secondaryBackground,
      borderColor: theme.alternate,
      height: 155.h,
      glowTopLeft: true,
      glowBottomRight: true,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      child: Center(
        child: Column(
          children: [
            AppText(
              text: isIncome
                  ? AppLocalizations.of(context)!.income
                  : AppLocalizations.of(context)!.expense,
              color: theme.secondaryText,
              fontSize: 14.sp,
            ),
            SizedBox(height: 8.h),
            AppText(
              text: "\$${AppFunctions.formatNumber(transaction?.amount ?? 0)}",
              color: isIncome ? Colors.green : Colors.red,
              fontSize: 32.sp,
              fontWeight: FontWeight.bold,
            ),
            SizedBox(height: 7.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, ),
              decoration: BoxDecoration(
                color: isIncome
                    ? Colors.green.withValues(alpha: 0.1)
                    : Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: AppText(
                text: transaction?.category?.title() ?? '--',
                color: isIncome ? Colors.green : Colors.red,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsCard(
      BuildContext context, ThemeColors theme, DateFormat dateFormat) {
    return AppGlowingContainer(
      glowColor: theme.primary,
      backgroundColor: theme.secondaryBackground,
      borderColor: theme.alternate,
      height: 250.h,
      glowTopRight: true,
      glowBottomLeft: true,
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: AppLocalizations.of(context)!.transactionDetails,
            color: theme.primaryText,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: 16.h),
          _buildDetailRow(
            context,
            AppLocalizations.of(context)!.type,
            transaction?.transactionType?.title() ?? 'N/A',
            theme,
          ),
          SizedBox(height: 12.h),
          _buildDetailRow(
            context,
            AppLocalizations.of(context)!.category,
            transaction?.category?.title() ?? 'N/A',
            theme,
          ),
          SizedBox(height: 12.h),
          _buildDetailRow(
            context,
            AppLocalizations.of(context)!.date,
            transaction?.date != null
                ? dateFormat.format(transaction?.date?.toDate() ?? DateTime.now())
                : 'N/A',
            theme,
          ),
          SizedBox(height: 12.h),
          if (transaction?.accountId != null &&
              transaction?.accountId?.isNotEmpty == true)
            _buildDetailRow(
              context,
              '${AppLocalizations.of(context)!.note}:',
              transaction?.note ?? 'N/A',
              theme,
            ),
          if (transaction?.reoccurOption != null) ...[
            SizedBox(height: 12.h),
            _buildDetailRow(
              context,
              AppLocalizations.of(context)!.repeats,
              transaction?.reoccurOption?.title() ?? 'None',
              theme,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailRow(
      BuildContext context, String title, String value, ThemeColors theme) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: AppText(
            text: title,
            color: theme.secondaryText,
            fontSize: 14.sp,
          ),
        ),
        Expanded(
          flex: 3,
          child: AppText(
            text: value,
            color: theme.primaryText,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.right,
            maxLines: 3,
          ),
        ),
      ],
    );
  }
}
