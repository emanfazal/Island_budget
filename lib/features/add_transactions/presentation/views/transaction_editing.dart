// // // class _TransactionTypeCard extends StatelessWidget {
// // //   final String title;
// // //   final IconData icon;
// // //   final Color iconColor;
// // //   final Color backgroundColor;
// // //   final Color textColor;
// // //   final VoidCallback onTap;
// // //   final bool isSelected; // Add a new parameter to check if the card is selected
// // //
// // //   const _TransactionTypeCard({
// // //     required this.title,
// // //     required this.icon,
// // //     required this.iconColor,
// // //     required this.backgroundColor,
// // //     required this.textColor,
// // //     required this.onTap,
// // //     this.isSelected = false, // Default value is false
// // //   });
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final theme = Provider.of<ThemeProvider>(context).colors;
// // //
// // //     return GestureDetector(
// // //       onTap: onTap,
// // //       child: Container(
// // //         width: 120.w,
// // //         height: 90.h,
// // //         decoration: BoxDecoration(
// // //           color: isSelected ? theme.primary : backgroundColor, // Update color if selected
// // //           borderRadius: BorderRadius.circular(10.r),
// // //         ),
// // //         child: Padding(
// // //           padding: EdgeInsets.all(10.r),
// // //           child: Column(
// // //             mainAxisAlignment: MainAxisAlignment.center,
// // //             crossAxisAlignment: CrossAxisAlignment.start,
// // //             children: [
// // //               Container(
// // //                 width: 34.r,
// // //                 height: 34.r,
// // //                 decoration: BoxDecoration(
// // //                   color: theme.primaryBackground,
// // //                   borderRadius: BorderRadius.circular(6.r),
// // //                 ),
// // //                 child: Icon(
// // //                   icon,
// // //                   color: isSelected ? theme.secondaryBackground : iconColor, // Update icon color if selected
// // //                   size: 20.r,
// // //                 ),
// // //               ),
// // //               8.hb,
// // //               AppText(
// // //                 text: title,
// // //                 fontSize: 13.sp,
// // //                 fontWeight: backgroundColor == theme.primary
// // //                     ? FontWeight.normal
// // //                     : FontWeight.w500,
// // //                 color: isSelected ? theme.secondaryBackground : textColor, // Update text color if selected
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// // //
// // // Consumer<AddTransactionProvider>(
// // // builder: (context, provider, child) => Row(
// // // children: [
// // // 20.wb,
// // // _TransactionTypeCard(
// // // title: AppLocalizations.of(context)!.addExpense,
// // // icon: Icons.account_balance_wallet,
// // // iconColor: theme.primaryText,
// // // backgroundColor: theme.secondaryBackground,
// // // textColor: theme.primaryText,
// // // isSelected: provider.transactionType == TransactionTypeEnum.expense, // Check if this is selected
// // // onTap: () {
// // // provider.setTransactionType(TransactionTypeEnum.expense);
// // // GoRouter.of(context).push(RoutePaths.addTransactions);
// // // },
// // // ),
// // // 12.wb,
// // // _TransactionTypeCard(
// // // title: AppLocalizations.of(context)!.addIncome,
// // // icon: Icons.credit_card,
// // // iconColor: theme.primaryText,
// // // backgroundColor: theme.secondaryBackground,
// // // textColor: theme.primaryText,
// // // isSelected: provider.transactionType == TransactionTypeEnum.income, // Check if this is selected
// // // onTap: () {
// // // provider.setTransactionType(TransactionTypeEnum.income);
// // // GoRouter.of(context).push(RoutePaths.addTransactions);
// // // },
// // // ),
// // // ],
// // // ),
// // // ),
// // import 'package:flutter/material.dart';
// //
// // class YearDropdown extends StatefulWidget {
// //   @override
// //   _YearDropdownState createState() => _YearDropdownState();
// // }
// //
// // class _YearDropdownState extends State<YearDropdown> {
// //   String _selectedYear = '2023'; // Initial year selection
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: Colors.orange, // Orange background color
// //         borderRadius: BorderRadius.circular(12), // Rounded corners
// //       ),
// //       child: Center(
// //         child: Row(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             // Displaying the selected year
// //             Text(
// //               'Year - $_selectedYear',
// //               style: TextStyle(
// //                 fontSize: 16.0,
// //                 color: Colors.white, // Text color
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             // DropdownButton for year selection
// //             DropdownButton<String>(
// //               value: _selectedYear,
// //               icon: Icon(
// //                 Icons.arrow_drop_down_outlined,
// //                 color: Colors.white, // Icon color
// //               ),
// //               elevation: 16,
// //               style: TextStyle(color: Colors.white),
// //               underline: Container(
// //                 height: 2,
// //                 color: Colors.transparent,
// //               ),
// //               onChanged: (String? newValue) {
// //                 setState(() {
// //                   _selectedYear = newValue!;
// //                 });
// //               },
// //               items: <String>['2023', '2024', '2025']
// //                   .map<DropdownMenuItem<String>>((String value) {
// //                 return DropdownMenuItem<String>(
// //                   value: value,
// //                   child: Text(value),
// //                 );
// //               }).toList(),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:provider/provider.dart';
// import 'package:intl/intl.dart';
//
// import 'package:spender/features/add_budget/presentation/providers/add_budget_provider.dart';
// import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
// import 'package:spender/features/add_transactions/presentation/providers/search_transaction_provider.dart';
// import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
// import 'package:spender/common/widgets/custom_text_form_field.dart';
// import 'package:spender/common/widgets/transaction_tile.dart';
// import 'package:spender/common/widgets/app_text.dart';
// import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
// import 'package:spender/l10n/app_localizations.dart';
// import 'package:spender/util/router/paths.dart';
//
// class TransactionHistoryScreen extends StatefulWidget {
//   const TransactionHistoryScreen({super.key});
//
//   @override
//   State<TransactionHistoryScreen> createState() =>
//       _TransactionHistoryScreenState();
// }
//
// class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   Future<List<TransactionModel>>? _transactionsFuture;
//   String _lastQuery = '';
//   String _selectedYear = '2023';
//
//   @override
//   void initState() {
//     super.initState();
//     _loadTransactions();
//     _searchController.addListener(_onSearchChanged);
//   }
//
//   void _onSearchChanged() {
//     final query = _searchController.text.trim();
//     if (query != _lastQuery) {
//       _lastQuery = query;
//       _loadTransactions();
//     }
//   }
//
//   Future<void> _loadTransactions() async {
//     final provider =
//     Provider.of<SearchTransactionProvider>(context, listen: false);
//     setState(() {
//       _transactionsFuture =
//           provider.getSearchedTransactions(context: context, query: _lastQuery);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Provider.of<ThemeProvider>(context).colors;
//     final budgetProvider = Provider.of<AddBudgetProvider>(context);
//     final dateFormat = DateFormat('MMM dd, yyyy');
//
//     // Access AddBudgetProvider to get dynamic categories and expenses
//     final categoryBudgets = budgetProvider.budgetModel.categoryBudgets;
//     num? totalExpense = budgetProvider.budgetModel.amount;
//
//     // Extract categories and calculate percentages dynamically from transactions
//     final transactions = budgetProvider.transactions;
//     final Map<String, double> categoryExpenses = {};
//
//     for (var transaction in transactions) {
//       final category = transaction.category?.title() ?? 'Unknown';
//       final amount = transaction.amount ?? 0.0;
//       categoryExpenses[category] =
//           (categoryExpenses[category] ?? 0) + amount;
//     }
//
//     final totalAmount =
//     categoryExpenses.values.fold(0.0, (a, b) => a + b);
//
//     final List<CategoryBarData> chartData =
//     categoryExpenses.entries.map((entry) {
//       final percent =
//       totalAmount == 0 ? 0 : (entry.value / totalAmount) * 100;
//       return CategoryBarData(
//         name: entry.key,
//         percentage: percent,
//         color: _getCategoryColor(entry.key),
//       );
//     }).toList();
//
//     return Scaffold(
//       backgroundColor: theme.secondaryBackground,
//       appBar: AppBar(
//         backgroundColor: theme.primary,
//         title: AppText(
//           text: AppLocalizations.of(context)!.transactionHistory,
//           fontSize: 18.sp,
//           color: theme.primaryText,
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.settings, color: theme.primaryText),
//             onPressed: () =>
//                 GoRouter.of(context).push(RoutePaths.notification),
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Search field
//           Container(
//             height: 50.h,
//             margin: EdgeInsets.symmetric(horizontal: 20.w),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(10),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.1),
//                   blurRadius: 10.r,
//                   offset: Offset(4.r, 4.r),
//                 ),
//               ],
//             ),
//             child: CustomTextFormField(
//               textColor: theme.primaryText,
//               controller: _searchController,
//               hintText: AppLocalizations.of(context)!.search,
//               prefixIcon: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 10.w),
//                 child: Icon(Icons.search),
//               ),
//               keyboardType: TextInputType.text,
//               fillColor: theme.secondaryBackground,
//             ),
//           ),
//           // Header with Categories and Total Expense
// // Header with Categories and Total Expense
//           Container(
//             padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//             decoration: BoxDecoration(
//               color: theme.secondaryBackground,
//               borderRadius: BorderRadius.only(
//                 bottomLeft: Radius.circular(12.r),
//                 bottomRight: Radius.circular(12.r),
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Category progress bars with dynamic percentage
//                 Container(
//                   padding: EdgeInsets.all(16.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         height: 30.h,
//                         child: HorizontalBarChart(data: chartData),
//                       ),
//
//                       SizedBox(height: 10.h),
//
//                       Wrap(
//                         spacing: 10.w,
//                         runSpacing: 6.h,
//                         children: chartData.map((item) {
//                           return Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               // Colored circle
//                               // Container(
//                               //   width: 10,
//                               //   height: 10,
//                               //   decoration: BoxDecoration(
//                               //     color: item.color,
//                               //     shape: BoxShape.circle,
//                               //   ),
//                               // ),
//                               // SizedBox(height: 4.h),
//                               // Category name
//                               AppText(
//                                 text: item.name,
//                                 fontSize: 12.sp,
//                                 color: theme.primaryText,
//                               ),
//                               // Percentage below
//                               AppText(
//                                 text: '${item.percentage.toStringAsFixed(0)}%',
//                                 fontSize: 10.sp,
//                                 color: theme.secondaryText,
//                               ),
//                             ],
//                           );
//                         }).toList(),
//                       ),
//
//
//                       SizedBox(height: 14.h),
//
//                       AppText(
//                         text: '\$${totalAmount.toStringAsFixed(2)}',
//                         fontSize: 26.sp,
//                         fontWeight: FontWeight.bold,
//                         color: theme.primaryText,
//                       ),
//                     ],
//                   ),
//                 )
//                 // Row(
//                 //   children: categoryExpenses.entries.map((entry) {
//                 //     final category = entry.key;
//                 //     final percentage = (entry.value / totalAmount) * 100;
//                 //
//                 //     return Expanded(
//                 //       flex: (percentage).toInt(), // Adjust the flex based on percentage
//                 //       child: Container(
//                 //         height: 30.h,
//                 //         margin: EdgeInsets.symmetric(horizontal: 4.w),
//                 //         decoration: BoxDecoration(
//                 //           color: _getCategoryColor(category), // Dynamic color based on category
//                 //           borderRadius: BorderRadius.circular(8.r),
//                 //         ),
//                 //         child: Center(
//                 //           child: Text(
//                 //             '${percentage.toStringAsFixed(0)}%', // Display percentage inside the bar
//                 //             style: TextStyle(
//                 //               color: Colors.white,
//                 //               fontWeight: FontWeight.bold,
//                 //               fontSize: 14.sp,
//                 //             ),
//                 //           ),
//                 //         ),
//                 //       ),
//                 //     );
//                 //   }).toList(),
//                 // ),
//                 ,
//                 SizedBox(height: 10.h),
//                 // Total Expense
//                 AppText(
//                   text: '\$${totalExpense?.toStringAsFixed(2)}',
//                   fontSize: 24.sp,
//                   fontWeight: FontWeight.bold,
//                   color: theme.primaryText,
//                 ),
//                 SizedBox(height: 4.h),
//                 // Percentage change dynamically
//                 AppText(
//                   text: '-12%', // Adjust dynamically based on your calculations
//                   fontSize: 16.sp,
//                   color: Colors.red,
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 16.h),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16.w),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 AppText(
//                   text: AppLocalizations.of(context)!.transaction,
//                   fontSize: 15.sp,
//                   fontWeight: FontWeight.w600,
//                 ),
//                 Container(
//                   decoration: BoxDecoration(
//                       color: theme.orange,
//
//                       borderRadius: BorderRadius.circular(12)
//                   ),
//                   child: Center(
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         AppText(
//                           text: 'Year - ',
//                           fontSize: 16.sp,
//                           color: theme.primaryText,
//                         ),
//                         DropdownButton<String>(
//                           value: _selectedYear,
//                           icon: Icon(
//                             Icons.arrow_drop_down_outlined,
//                             color: Colors.white, // Icon color
//                           ),
//                           elevation: 16,
//                           style: TextStyle(color: Colors.white),
//                           underline: Container(
//                             height: 2,
//                             color: Colors.transparent,
//                           ),
//                           onChanged: (String? newValue) {
//                             setState(() {
//                               _selectedYear = newValue!;
//                             });
//                           },
//                           items: <String>['2023', '2024', '2025']
//                               .map<DropdownMenuItem<String>>((String value) {
//                             return DropdownMenuItem<String>(
//                               value: value,
//                               child: Text(value),
//                             );
//                           }).toList(),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 16.h),
//           // Results section
//           Expanded(
//             child: FutureBuilder<List<TransactionModel>>(
//               future: _transactionsFuture,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return Center(
//                     child: CircularProgressIndicator(
//                       color: theme.primary,
//                     ),
//                   );
//                 }
//
//                 if (snapshot.hasError) {
//                   return Center(
//                     child: AppText(text: snapshot.error.toString()),
//                   );
//                 }
//
//                 final data = snapshot.data ?? [];
//                 if (data.isEmpty) {
//                   return Center(
//                     child: AppText(
//                       text: AppLocalizations.of(context)!.noResultsFound,
//                       fontSize: 16.sp,
//                       fontWeight: FontWeight.w500,
//                       color: theme.secondaryText,
//                     ),
//                   );
//                 }
//
//                 return ListView.builder(
//                   padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 10.h),
//                   itemCount: data.length,
//                   itemBuilder: (context, index) {
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 5.0),
//                       child: TransactionTile(transaction: data[index]),
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Color _getCategoryColor(String category) {
//     // Your custom color palette
//     const palette = [
//       Color(0xFFB3B7FF), // light purple
//       Color(0xFFD1D1D1), // grey
//       Color(0xFFF2E4D5), // beige
//       Color(0xFF80E0D9), // teal
//       Color(0xFFF8C8CC), // pink
//     ];
//
//     // Predefined colors for some known categories (optional)
//     const predefinedColors = {
//       'Lifestyle': Color(0xFFB3B7FF),
//       'Food': Color(0xFF80E0D9),
//       'Otomotif': Color(0xFFD1D1D1),
//       'Living Cost': Color(0xFFF2E4D5),
//       'Coffee': Color(0xFFF8C8CC),
//     };
//
//     if (predefinedColors.containsKey(category)) {
//       return predefinedColors[category]!;
//     }
//
//     // Dynamic assignment from palette
//     final index = category.hashCode % palette.length;
//     return palette[index];
//   }
// }
//
// /// ===================
// /// Gradient Bar Logic
// /// ===================
//
// class CategoryBarData {
//   final String name;
//   final num percentage;
//   final Color color;
//
//   CategoryBarData({
//     required this.name,
//     required this.percentage,
//     required this.color,
//   });
// }
//
// class HorizontalBarChart extends StatelessWidget {
//   final List<CategoryBarData> data;
//   final double gap;
//
//   const HorizontalBarChart({
//     super.key,
//     required this.data,
//     this.gap = 0.02,
//   });
//
//   List<double> get processedStops {
//     final totalGaps = gap * (data.length - 1);
//     final total = data.fold(0.0, (a, b) => a + b.percentage);
//
//     return data.fold<List<double>>([0.0], (list, d) {
//       list.add(list.last + d.percentage * (1 - totalGaps) / total);
//       list.add(list.last);
//       list.add(list.last + gap);
//       list.add(list.last);
//       return list;
//     })
//       ..removeLast()
//       ..removeLast()
//       ..removeLast();
//   }
//
//   List<Color> get processedColors {
//     return data.fold<List<Color>>([], (list, d) {
//       return [...list, d.color, d.color, Colors.transparent, Colors.transparent];
//     })
//       ..removeLast()
//       ..removeLast();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 220,
//       decoration: BoxDecoration(
//
//         borderRadius: BorderRadius.circular(12),
//         gradient: LinearGradient(
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//           stops: processedStops,
//           colors: processedColors,
//         ),
//       ),
//     );
//   }
// }
