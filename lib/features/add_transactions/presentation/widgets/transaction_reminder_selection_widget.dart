// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import 'package:spender/common/extensions/num.dart';
// import 'package:spender/common/widgets/app_text.dart';
// import 'package:spender/features/add_transactions/presentation/bottomsheets/time_picker_bottom_sheet.dart';
// import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
// import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

// class TransactionReminderSelectionWidget extends StatelessWidget {
//   const TransactionReminderSelectionWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Provider.of<ThemeProvider>(context).colors;
//     return Consumer<AddTransactionProvider>(
//       builder: (context, provider, child) => GestureDetector(
//         onTap: () async {
//           await showModalBottomSheet<TimeOfDay>(
//             context: context,
//             backgroundColor: Colors.transparent,
//             isScrollControlled: true,
//             builder: (context) => TimeSelectorBottomSheet(
//               initialTime: provider.selectedReminder ?? TimeOfDay.now(),
//             ),
//           );
//         },
//         child: Container(
//           width: 1.sw,
//           height: 62.h,
//           decoration: BoxDecoration(
//             color: theme.secondaryBackground,
//             borderRadius: BorderRadius.circular(10.r),
//           ),
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 14.w),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         Icon(
//                           Icons.access_time,
//                           color: theme.secondaryText,
//                           size: 18.r,
//                         ),
//                         12.wb,
//                         AppText(
//                           text: 'Set Reminder',
//                           fontSize: 14.sp,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ],
//                     ),
//                     Icon(
//                       Icons.chevron_right,
//                       color: theme.secondaryText,
//                       size: 20.r,
//                     ),
//                   ],
//                 ),
//                 5.hb,
//                 AppText(
//                   text: provider.selectedReminder != null
//                       ? DateFormat('hh:mm a').format(
//                           DateTime(
//                             DateTime.now().year,
//                             DateTime.now().month,
//                             DateTime.now().day,
//                             provider.selectedReminder!.hour,
//                             provider.selectedReminder!.minute,
//                           ),
//                         )
//                       : "Select Time",
//                   fontSize: 13.sp,
//                   color: theme.secondaryText,
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
