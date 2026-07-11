import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import 'package:spender/features/add_budget/presentation/providers/add_budget_provider.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/add_transactions/presentation/providers/search_transaction_provider.dart';
import 'package:spender/features/history/presentation/widgets/all_filter_widget.dart';
import 'package:spender/features/report/presentation/providers/report_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/common/widgets/custom_text_form_field.dart';
import 'package:spender/common/widgets/transaction_tile.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:tabler_icons/tabler_icons.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  Future<List<TransactionModel>>? _transactionsFuture;
  String _lastQuery = '';
  String _selectedYear = '2023';

  @override
  void initState() {
    super.initState();
    _loadTransactions();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    final query = _searchController.text.trim();
    if (query != _lastQuery) {
      _lastQuery = query;
      _loadTransactions();
    }
  }

  Future<void> _loadTransactions() async {
    final provider =
    Provider.of<SearchTransactionProvider>(context, listen: false);
    setState(() {
      _transactionsFuture =
          provider.getSearchedTransactions(context: context, query: _lastQuery);
    });
  }
// Generate a list of years from a start year to the current year
  List<String> getYearList({int startYear = 2000}) {
    final currentYear = DateTime.now().year;
    return List.generate(currentYear - startYear + 1, (index) => (startYear + index).toString())
        .reversed
        .toList(); // reversed to show newest year first
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final budgetProvider = Provider.of<AddBudgetProvider>(context);
    final reportProvider = Provider.of<ReportProvider>(context);

    // Extract categories and calculate percentages dynamically from transactions
    final transactions = budgetProvider.transactions;
    final Map<String, double> categoryExpenses = {};

    for (var transaction in transactions) {
      final category = transaction.category?.title() ?? 'Unknown';
      final amount = transaction.amount ?? 0.0;
      categoryExpenses[category] =
          (categoryExpenses[category] ?? 0) + amount;
    }

    final totalAmount =
    categoryExpenses.values.fold(0.0, (a, b) => a + b);

    final List<CategoryBarData> chartData =
    categoryExpenses.entries.map((entry) {
      final percent = totalAmount == 0 ? 0 : (entry.value / totalAmount) * 100;
      return CategoryBarData(
        name: entry.key,
        percentage: percent,
        color: _getCategoryColor(entry.key),
      );
    }).toList();

    // Budget percentage
    final budgetAmount = budgetProvider.budgetModel.amount ?? 0;
    final expense = totalAmount;
    // Budget percentage

    final budgetUsagePercent =
    budgetAmount > 0 ? (expense / budgetAmount).clamp(0, 1) : 0;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white
        ),
        backgroundColor: theme.primary,
        title: AppText(
          text: AppLocalizations.of(context)!.transactionHistory,
          fontSize: 18.sp,
          color: theme.primaryText,
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings, color: theme.primaryText),
            onPressed: () =>
                GoRouter.of(context).push(RoutePaths.notification),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search field
          // Search field with download statement and filter options
          Container(

            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: theme.secondaryBackground,

                ),
              ],
            ),
            child: Column(
              children: [
                CustomTextFormField(
                  textColor: theme.primaryText,
                  controller: _searchController,
                  hintText: AppLocalizations.of(context)!.search,
                  prefixIcon: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Icon(Icons.search, color: theme.secondaryText),
                  ),
                  keyboardType: TextInputType.text,
                  fillColor: theme.secondaryBackground,
                  radius: 10,
                ),
                SizedBox(height: 10.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Container(
                      height: 35.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black,

                          ),
                        ],
                      ),


                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: AppText(text: 'Download Statement',
                              fontSize: 10.sp,
                              color: theme.primaryText,

                            ),
                          ),
                          IconButton(
                            icon: Icon(TablerIcons.download, color: theme.primaryText,size:20.h),
                            onPressed: () {
                              // Implement download statement logic
                            },
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 35.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black,

                          ),
                        ],
                      ),


                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: AppText(text: 'Filter',
                              fontSize: 10.sp,
                              color: theme.primaryText,

                            ),
                          ),
                          InkWell(
                            onTap: () {
                              showModalBottomSheet<void>(
                                isScrollControlled: true,
                                backgroundColor: Color(0x65000000),
                                context: context,
                                builder: (context) {
                                  return GestureDetector(
                                    onTap: () {
                                      FocusScope.of(context).unfocus();
                                      FocusManager.instance.primaryFocus?.unfocus();
                                    },
                                    child: Padding(
                                      padding: MediaQuery.viewInsetsOf(context),
                                      child: AllFilterWidget(),
                                    ),
                                  );
                                },
                              );
                            },
                            borderRadius: BorderRadius.circular(10.r),
                            child: Padding(
                              padding: const EdgeInsets.only(right:10.0,left: 10),
                              child: Icon(
                                Icons.filter_list_sharp,
                                color: theme.primaryText,
                                size: 18.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          SizedBox(height: 30.h,),
          // Header with Categories and Total Expense
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: theme.secondaryBackground,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(12.r),
                bottomRight: Radius.circular(12.r),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category progress bars
                Container(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 30.h,
                        child: HorizontalBarChart(data: chartData),
                      ),
                      SizedBox(height: 10.h),
                      Wrap(
                        spacing: 10.w,
                        runSpacing: 6.h,
                        children: chartData.map((item) {
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppText(
                                text: item.name,
                                fontSize: 12.sp,
                                color: theme.primaryText,
                              ),
                              AppText(
                                text: '${item.percentage.toStringAsFixed(0)}%',
                                fontSize: 10.sp,
                                color: theme.secondaryText,
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 14.h),
                      Row(
                        children: [
                          AppText(
                            text: '\$${totalAmount.toStringAsFixed(2)}',
                            fontSize: 26.sp,
                            fontWeight: FontWeight.bold,
                            color: theme.primaryText,
                          ),
                          SizedBox(width: 15.w),
                          Container(
                            height: 40.h, // make sure height fits the text and icon
                            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.r),
                              color: budgetUsagePercent < 0
                                  ? Colors.red.withOpacity(0.2) // translucent red background
                                  : Colors.green.withOpacity(0.2), // translucent green background
                            ),
                            child: Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    budgetUsagePercent < 0 ? TablerIcons.trending_down : TablerIcons.trending_up,
                                    size: 16.sp,
                                    color: budgetUsagePercent < 0 ? Colors.red : Colors.green,
                                  ),
                                  SizedBox(width: 4.w), // space between text and icon

                                  AppText(
                                    text: '${(budgetUsagePercent * 100).toStringAsFixed(0)}%',
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w900,
                                    color: budgetUsagePercent < 0 ? Colors.red : Colors.green,
                                  ),

                                ],
                              ),
                            ),
                          )


                        ],
                      ),
                    ],
                  ),
                ),

                // Budget usage percentage



              ],
            ),
          ),
          SizedBox(height: 16.h),
          // Year selector
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  text: AppLocalizations.of(context)!.transaction,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
                Container(
                  height: 35.h,
                  decoration: BoxDecoration(
                      color: theme.orange,
                      borderRadius: BorderRadius.circular(12)),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: AppText(
                            text: 'Year - ',
                            fontSize: 16.sp,
                            color: theme.primaryText,
                          ),
                        ),
                        DropdownButton<String>(
                          value: _selectedYear,
                          icon: Icon(Icons.arrow_drop_down_outlined, color: Colors.white),
                          elevation: 16,
                          style: TextStyle(color: Colors.white),
                          underline: Container(height: 0, color: Colors.transparent),
                          dropdownColor: Colors.transparent,
                          onChanged: (String? newValue) {
                            setState(() {
                              _selectedYear = newValue!;
                            });
                          },
                          items: getYearList(startYear: 2000).map<DropdownMenuItem<String>>((String year) {
                            return DropdownMenuItem<String>(
                              value: year,
                              child: Text(year),
                            );
                          }).toList(),
                        )

                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          // Transaction list
          Expanded(
            child: FutureBuilder<List<TransactionModel>>(
              future: _transactionsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: theme.primary,
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: AppText(text: snapshot.error.toString()),
                  );
                }

                final data = snapshot.data ?? [];
                if (data.isEmpty) {
                  return Center(
                    child: AppText(
                      text: AppLocalizations.of(context)!.noResultsFound,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: theme.secondaryText,
                    ),
                  );
                }

                return ListView.builder(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5.0),
                      child: TransactionTile(transaction: data[index]),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Color _getCategoryColor(String category) {
    const palette = [
      Color(0xFFB3B7FF),
      Color(0xFFD1D1D1),
      Color(0xFFF2E4D5),
      Color(0xFF80E0D9),
      Color(0xFFF8C8CC),
    ];

    const predefinedColors = {
      'Lifestyle': Color(0xFFB3B7FF),
      'Food': Color(0xFF80E0D9),
      'Otomotif': Color(0xFFD1D1D1),
      'Living Cost': Color(0xFFF2E4D5),
      'Coffee': Color(0xFFF8C8CC),
    };

    if (predefinedColors.containsKey(category)) {
      return predefinedColors[category]!;
    }

    final index = category.hashCode % palette.length;
    return palette[index];
  }

  Color _getProgressColor(double percent,  theme) {
    if (percent >= 0.7) return Colors.red;
    if (percent >= 0.4) return Colors.orange;
    return Colors.green;
  }
}

/// ===================
/// Gradient Bar Logic
/// ===================

class CategoryBarData {
  final String name;
  final num percentage;
  final Color color;

  CategoryBarData({
    required this.name,
    required this.percentage,
    required this.color,
  });
}

class HorizontalBarChart extends StatelessWidget {
  final List<CategoryBarData> data;
  final double gap;

  const HorizontalBarChart({
    super.key,
    required this.data,
    this.gap = 0.02,
  });

  List<double> get processedStops {
    final totalGaps = gap * (data.length - 1);
    final total = data.fold(0.0, (a, b) => a + b.percentage);

    return data.fold<List<double>>([0.0], (list, d) {
      list.add(list.last + d.percentage * (1 - totalGaps) / total);
      list.add(list.last);
      list.add(list.last + gap);
      list.add(list.last);
      return list;
    })
      ..removeLast()
      ..removeLast()
      ..removeLast();
  }

  List<Color> get processedColors {
    return data.fold<List<Color>>([], (list, d) {
      return [...list, d.color, d.color, Colors.transparent, Colors.transparent];
    })
      ..removeLast()
      ..removeLast();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          stops: processedStops,
          colors: processedColors,
        ),
      ),
    );
  }
}
