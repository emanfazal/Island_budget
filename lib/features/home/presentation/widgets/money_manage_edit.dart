// import 'dart:ui';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import 'package:spender/common/extensions/num.dart';
// import 'package:spender/common/functions/app_functions.dart';
// import 'package:spender/common/widgets/app_text.dart';
// import 'package:spender/features/add_budget/presentation/providers/add_budget_provider.dart';
// import 'package:spender/features/home/presentation/providers/home_animation_provider.dart';
// import 'package:spender/features/home/presentation/widgets/budget_card_slider.dart';
// import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
// import 'package:spender/l10n/app_localizations.dart';
// import 'package:spender/util/router/paths.dart';
// import 'package:tabler_icons/tabler_icons.dart';
//
// class MoneyManagerCard extends StatefulWidget {
//   const MoneyManagerCard({
//     super.key,
//   });
//
//   @override
//   State<MoneyManagerCard> createState() => _MoneyManagerCardState();
// }
//
// class _MoneyManagerCardState extends State<MoneyManagerCard>
//     with TickerProviderStateMixin {
//   @override
//   void initState() {
//     super.initState();
//     final homeAnimProvider =
//     Provider.of<HomeAnimationProvider>(context, listen: false);
//     Future.delayed(const Duration(milliseconds: 100), () {
//       homeAnimProvider.initAnimations(this);
//       homeAnimProvider.bottomLineAnimSet();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Provider.of<ThemeProvider>(context).colors;
//     final budget = Provider.of<AddBudgetProvider>(context);
//
//     return Container(
//       width: 1.sw,
//       height: 280.h,
//       decoration: BoxDecoration(
//         color: theme.secondaryBackground,
//         borderRadius: BorderRadius.circular(10.r),
//       ),
//       child: Stack(
//         children: [
//           Consumer<HomeAnimationProvider>(
//             builder: (context, animProvider, child) => Align(
//                 alignment: Alignment.bottomLeft,
//                 child: AnimatedContainer(
//                   duration: const Duration(milliseconds: 1000),
//                   margin: EdgeInsets.only(left: 1.w, bottom: 1.h),
//                   width: animProvider.bottomLineAnim ? 280.w : 0.w,
//                   height: 10.h,
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [theme.primary, theme.secondary],
//                       stops: const [0.7, 1.0],
//                       begin: const AlignmentDirectional(-0.98, 1.0),
//                       end: const AlignmentDirectional(0.98, -1.0),
//                     ),
//                     borderRadius: BorderRadius.circular(10.r),
//                   ),
//                 )),
//           ),
//
//           /// Main Content with Blur Effect
//           Padding(
//             padding: EdgeInsets.only(bottom: 2.h),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(10.r),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: theme.secondaryBackground,
//                   borderRadius: BorderRadius.circular(10.r),
//                 ),
//                 child: Stack(
//                   clipBehavior: Clip.none,
//                   children: [
//
//                     /// ───────── MAIN CARD CONTENT (FIXED) ─────────
//                     Padding(
//                       padding: EdgeInsets.all(14.w),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//
//                           _buildHeader(context, theme, budget),
//                           18.hb,
//                           _buildExpenseIncome(context, theme, budget),
//                           24.hb,
//                           SizedBox(height:40.h),
//                           /// ADD BUDGET (FIXED — DOES NOT MOVE)
//                           InkWell(
//                             onTap: () => GoRouter.of(context).push(RoutePaths.addBudget),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Container(
//                                   width: 32.w,
//                                   height: 32.w,
//                                   decoration: BoxDecoration(
//                                     color: theme.seconderyLite,
//                                     borderRadius: BorderRadius.circular(6.r),
//                                   ),
//                                   alignment: Alignment.center,
//                                   child: Icon(
//                                     TablerIcons.plus,
//                                     color: theme.primary,
//                                     size: 18.sp,
//                                   ),
//                                 ),
//                                 6.hb,
//                                 AppText(
//                                   text: AppLocalizations.of(context)!.addBudget,
//                                   fontSize: 10.sp,
//                                   color: theme.secondaryText,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     SizedBox(width: 20.w,),
//                     Positioned(
//                       left: 60.w,
//                       right: 14.w,
//                       bottom: -45.h, // cards slide ABOVE the card
//                       child: BudgetCardSlider(),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   Widget _buildHeader(
//       BuildContext context,
//       dynamic theme,
//       AddBudgetProvider budget,
//       ) {
//     return InkWell(
//       onTap: () => budget.selectBudgetMonthYear(context),
//       borderRadius: BorderRadius.circular(8.r),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               Icon(
//                 TablerIcons.chart_bar,
//                 color: theme.secondaryText,
//                 size: 18.sp,
//               ),
//               6.wb,
//               AppText(
//                 text: AppLocalizations.of(context)!.moneyManager,
//                 fontSize: 13.sp,
//                 fontWeight: FontWeight.w600,
//                 color: theme.secondaryText,
//               ),
//               4.wb,
//               Icon(
//                 TablerIcons.chevron_right,
//                 color: theme.primary,
//                 size: 16.sp,
//               ),
//               4.wb,
//               ShaderMask(
//                 shaderCallback: (bounds) => LinearGradient(
//                   colors: [theme.primary, theme.secondary],
//                 ).createShader(bounds),
//                 child: AppText(
//                   text:
//                   '${DateFormat('MMM').format(budget.selectedMonthYear)} ${DateFormat('yyyy').format(budget.selectedMonthYear)}',
//                   fontSize: 13.sp,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.white,
//                 ),
//               ),
//             ],
//           ),
//           Container(
//             width: 28.w,
//             height: 28.w,
//             decoration: BoxDecoration(
//               color: theme.seconderyLite,
//               borderRadius: BorderRadius.circular(8.r),
//             ),
//             alignment: Alignment.center,
//             child: Icon(
//               TablerIcons.chevron_right,
//               color: theme.primary,
//               size: 18.sp,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   Widget _buildExpenseIncome(
//       BuildContext context,
//       dynamic theme,
//       AddBudgetProvider budget,
//       ) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//
//         /// EXPENSE (LEFT)
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Icon(
//                   TablerIcons.arrow_up_right,
//                   color: theme.error,
//                   size: 16.sp,
//                 ),
//                 6.wb,
//                 AppText(
//                   text: AppLocalizations.of(context)!.expense,
//                   fontSize: 12.sp,
//                   color: theme.secondaryText,
//                 ),
//               ],
//             ),
//             6.hb,
//             AppText(
//               text: '\$ ${AppFunctions.formatNumber(budget.expense)}',
//               fontSize: 18.sp,
//               fontWeight: FontWeight.w600,
//               color: theme.primaryText,
//             ),
//           ],
//         ),
//
//         /// INCOME (RIGHT)
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//             Row(
//               children: [
//                 Icon(
//                   TablerIcons.check,
//                   color: theme.primary,
//                   size: 16.sp,
//                 ),
//                 6.wb,
//                 AppText(
//                   text: AppLocalizations.of(context)!.income,
//                   fontSize: 12.sp,
//                   color: theme.secondaryText,
//                 ),
//               ],
//             ),
//             6.hb,
//             AppText(
//               text: '\$ ${AppFunctions.formatNumber(budget.income)}',
//               fontSize: 18.sp,
//               fontWeight: FontWeight.w600,
//               color: theme.primaryText,
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }