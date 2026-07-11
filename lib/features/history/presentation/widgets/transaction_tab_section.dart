import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/history/presentation/widgets/category_section.dart';
import 'package:spender/features/history/presentation/widgets/history_transaction_list.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';

class TransactionTabsSection extends StatefulWidget {
  const TransactionTabsSection({super.key});

  @override
  State<TransactionTabsSection> createState() => _TransactionTabsSectionState();
}

class _TransactionTabsSectionState extends State<TransactionTabsSection> {
  String _selectedTab = 'Transaction';

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> tabs = {
      'Transaction': AppLocalizations.of(context)!.transaction,
      'Categories': AppLocalizations.of(context)!.categories,
    };
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Column(
      children: [
        // Tab Header
        Container(
          width: double.infinity,
          height: 44.h,
          color: theme.secondaryBackground,
          child: Row(
            children: tabs.entries.map((tab) {
              return Expanded(
                child: _TransactionTab(
                  title: tab.value,
                  isActive: _selectedTab == tab.key,
                  onTap: () => setState(() => _selectedTab = tab.key),
                ),
              );
            }).toList(),
          ),
        ),
        10.hb,
        // Tab Content
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: _buildTabContent(),
          ),
        ),
      ],
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTab) {
      case 'Categories':
        return const CategorySection();
      default:
        return const TransactionListSection();
    }
  }
}

class _TransactionTab extends StatelessWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _TransactionTab({
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? theme.primary : theme.transparent,
              width: 2.h,
            ),
          ),
        ),
        child: Center(
          child: AppText(
            text: title,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: isActive ? theme.primary : theme.secondaryText,
          ),
        ),
      ),
    );
  }
}
