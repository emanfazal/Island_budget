import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/provider/calender_date_select_provider.dart';
import 'package:spender/common/widgets/app_filled_button.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/presentation/providers/add_account_provider.dart';
import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:tabler_icons/tabler_icons.dart';

class AllFilterWidget extends StatefulWidget {
  const AllFilterWidget({
    super.key,
  });

  @override
  State<AllFilterWidget> createState() => _AllFilterWidgetState();
}

class _AllFilterWidgetState extends State<AllFilterWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);

    return Consumer<AddTransactionProvider>(
      builder: (context, provider, child) => Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          width: 1.sw,
          height: 600.h,
          decoration: BoxDecoration(
            color: theme.colors.secondaryBackground,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.r),
              topRight: Radius.circular(20.r),
            ),
          ),
          child: Column(
            children: [
              // Header with close button
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 34.r,
                        height: 34.r,
                        decoration: BoxDecoration(
                          color: theme.colors.secondaryBackground,
                          shape: BoxShape.circle,
                          border: Border.all(color: theme.colors.alternate),
                        ),
                        child: Center(
                          child: Icon(
                            TablerIcons.x,
                            size: 20.sp,
                            color: theme.colors.primaryText,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Title and Clear All
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        AppText(
                          text: AppLocalizations.of(context)!.filters,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w600,
                          color: theme.colors.primaryText,
                        ),
                        if (provider.totalFilters > 0) ...[
                          8.wb,
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colors.primary,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: AppText(
                              text: '${provider.totalFilters}',
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        provider.clearAllFilters();
                      },
                      child: AppText(
                        text: AppLocalizations.of(context)!.clearAll,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: theme.colors.primary,
                      ),
                    ),
                  ],
                ),
              ),

              12.hb,

              // Divider
              Container(
                height: 1,
                width: 1.sw,
                color: theme.colors.alternate,
              ),

              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left sidebar - Filter categories
                    Container(
                      width: 140.w,
                      decoration: BoxDecoration(
                        color: theme.colors.seconderyLite,
                      ),
                      child: ListView(
                        children: FilterEnum.values.map((filter) {
                          return _buildFilterCategory(
                            filter,
                            filter.title(),
                            theme,
                            provider,
                          );
                        }).toList(),
                      ),
                    ),

                    // Right content - Filter options
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 12.h,
                        ),
                        child: _buildOptionsList(provider, theme),
                      ),
                    ),
                  ],
                ),
              ),

              // Apply Button Section
              AppFilledButton(
                  text: AppLocalizations.of(context)!.apply,
                  onTap: () async {
                    final calProvider = Provider.of<CalenderDateSelectProvider>(
                        context,
                        listen: false);
                    GoRouter.of(context).pop();
                    await provider.getTransactions(
                        date: calProvider.selectedDate);
                  })
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterCategory(
    FilterEnum filter,
    String title,
    ThemeProvider theme,
    AddTransactionProvider provider,
  ) {
    final isSelected = provider.filter == filter;
    int selectionCount = 0;

    switch (filter) {
      case FilterEnum.categories:
        selectionCount = provider.selectedCategories.length;
        break;
      case FilterEnum.accounts:
        selectionCount = provider.selectedAccounts.length;
        break;
      case FilterEnum.transactionType:
        selectionCount = provider.selectedTransactionTypes.length;
        break;
      case FilterEnum.reoccur:
        selectionCount = provider.selectedReoccurOptions.length;
        break;
    }

    final hasSelections = selectionCount > 0;

    return GestureDetector(
      onTap: () {
        provider.selectFilter(filter);
      },
      child: Container(
        width: double.infinity,
        height: 54.h,
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colors.secondaryBackground
              : Colors.transparent,
          border: isSelected
              ? Border(
                  left: BorderSide(
                    color: theme.colors.primary,
                    width: 3.w,
                  ),
                )
              : null,
        ),
        child: Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: Row(
            children: [
              Expanded(
                child: AppText(
                  text: title,
                  fontSize: 14.sp,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected
                      ? theme.colors.primaryText
                      : theme.colors.secondaryText,
                ),
              ),
              if (hasSelections) ...[
                8.wb,
                Container(
                  width: 20.r,
                  height: 20.r,
                  decoration: BoxDecoration(
                    color: theme.colors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: AppText(
                      text: '$selectionCount',
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
              16.wb,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionsList(
      AddTransactionProvider provider, ThemeProvider theme) {
    final addAccountProvider =
        Provider.of<AddAccountProvider>(context, listen: false);
    switch (provider.filter) {
      case FilterEnum.categories:
        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: CategoryEnum.values.length,
          itemBuilder: (context, index) {
            final category = CategoryEnum.values[index];
            final isSelected = provider.selectedCategories.contains(category);
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: _buildCategoryItem(category, isSelected, theme, provider),
            );
          },
        );

      case FilterEnum.accounts:
        // Assuming you have access to accounts list from provider
        final accounts = addAccountProvider
            .accounts; // You'll need to add this to your provider
        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: accounts.length,
          itemBuilder: (context, index) {
            final account = accounts[index];
            final isSelected = provider.selectedAccounts
                .any((selected) => selected.id == account.id);
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: _buildAccountItem(account, isSelected, theme, provider),
            );
          },
        );

      case FilterEnum.transactionType:
        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: TransactionTypeEnum.values.length,
          itemBuilder: (context, index) {
            final type = TransactionTypeEnum.values[index];
            final isSelected = provider.selectedTransactionTypes.contains(type);
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child:
                  _buildTransactionTypeItem(type, isSelected, theme, provider),
            );
          },
        );

      case FilterEnum.reoccur:
        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: ReoccurOption.values.length,
          itemBuilder: (context, index) {
            final reoccur = ReoccurOption.values[index];
            final isSelected =
                provider.selectedReoccurOptions.contains(reoccur);
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: _buildReoccurItem(reoccur, isSelected, theme, provider),
            );
          },
        );
    }
  }

  Widget _buildCategoryItem(
    CategoryEnum category,
    bool isSelected,
    ThemeProvider theme,
    AddTransactionProvider provider,
  ) {
    return GestureDetector(
      onTap: () => provider.toggleCategory(category),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 14.h,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colors.primary.withValues(alpha: 0.1)
              : theme.colors.secondaryBackground,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? theme.colors.primary : theme.colors.alternate,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: AppText(
                text: category
                    .title(), // Make sure CategoryEnum has title() method
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: isSelected
                    ? theme.colors.primary
                    : theme.colors.primaryText,
              ),
            ),
            Container(
              width: 20.r,
              height: 20.r,
              decoration: BoxDecoration(
                color: isSelected ? theme.colors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(
                  color: isSelected
                      ? theme.colors.primary
                      : theme.colors.secondaryText,
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Icon(
                        TablerIcons.check,
                        size: 14.sp,
                        color: Colors.white,
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountItem(
    AccountModel account,
    bool isSelected,
    ThemeProvider theme,
    AddTransactionProvider provider,
  ) {
    return GestureDetector(
      onTap: () => provider.toggleAccount(account),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 14.h,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colors.primary.withValues(alpha: 0.1)
              : theme.colors.secondaryBackground,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? theme.colors.primary : theme.colors.alternate,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: AppText(
                text: account.nickName ??
                    "", // Assuming AccountModel has name property
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: isSelected
                    ? theme.colors.primary
                    : theme.colors.primaryText,
              ),
            ),
            Container(
              width: 20.r,
              height: 20.r,
              decoration: BoxDecoration(
                color: isSelected ? theme.colors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(
                  color: isSelected
                      ? theme.colors.primary
                      : theme.colors.secondaryText,
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Icon(
                        TablerIcons.check,
                        size: 14.sp,
                        color: Colors.white,
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionTypeItem(
    TransactionTypeEnum type,
    bool isSelected,
    ThemeProvider theme,
    AddTransactionProvider provider,
  ) {
    return GestureDetector(
      onTap: () => provider.toggleTransactionType(type),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 14.h,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colors.primary.withValues(alpha: 0.1)
              : theme.colors.secondaryBackground,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? theme.colors.primary : theme.colors.alternate,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: AppText(
                text: type
                    .title(), // Make sure TransactionTypeEnum has title() method
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: isSelected
                    ? theme.colors.primary
                    : theme.colors.primaryText,
              ),
            ),
            Container(
              width: 20.r,
              height: 20.r,
              decoration: BoxDecoration(
                color: isSelected ? theme.colors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(
                  color: isSelected
                      ? theme.colors.primary
                      : theme.colors.secondaryText,
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Icon(
                        TablerIcons.check,
                        size: 14.sp,
                        color: Colors.white,
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReoccurItem(
    ReoccurOption reoccur,
    bool isSelected,
    ThemeProvider theme,
    AddTransactionProvider provider,
  ) {
    return GestureDetector(
      onTap: () => provider.toggleReoccurOption(reoccur),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 14.h,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colors.primary.withValues(alpha: 0.1)
              : theme.colors.secondaryBackground,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? theme.colors.primary : theme.colors.alternate,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: AppText(
                text: reoccur
                    .title(), // Make sure ReoccurOption has title() method
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: isSelected
                    ? theme.colors.primary
                    : theme.colors.primaryText,
              ),
            ),
            Container(
              width: 20.r,
              height: 20.r,
              decoration: BoxDecoration(
                color: isSelected ? theme.colors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(
                  color: isSelected
                      ? theme.colors.primary
                      : theme.colors.secondaryText,
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Icon(
                        TablerIcons.check,
                        size: 14.sp,
                        color: Colors.white,
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
