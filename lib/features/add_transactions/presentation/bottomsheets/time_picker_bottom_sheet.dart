// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:provider/provider.dart';
// import 'package:spender/common/extensions/num.dart';
// import 'package:spender/common/widgets/app_filled_button.dart';
// import 'package:spender/common/widgets/app_text.dart';
// import 'package:spender/features/add_transactions/presentation/providers/add_transaction_provider.dart';
// import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

// class TimeSelectorBottomSheet extends StatefulWidget {
//   final TimeOfDay? initialTime;

//   const TimeSelectorBottomSheet({
//     super.key,
//     this.initialTime,
//   });

//   @override
//   State<TimeSelectorBottomSheet> createState() =>
//       _TimeSelectorBottomSheetState();
// }

// class _TimeSelectorBottomSheetState extends State<TimeSelectorBottomSheet> {
//   TimeOfDay? _selectedTime;

//   @override
//   void initState() {
//     super.initState();
//     _selectedTime = widget.initialTime ?? TimeOfDay.now();
//   }

//   Future<void> _showTimePicker() async {
//     final TimeOfDay? picked = await showTimePicker(
//       context: context,
//       initialTime: _selectedTime ?? TimeOfDay.now(),
//       builder: (BuildContext context, Widget? child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: ColorScheme.light(
//               primary: Provider.of<ThemeProvider>(context, listen: false)
//                   .colors
//                   .primary,
//               onPrimary: Provider.of<ThemeProvider>(context, listen: false)
//                   .colors
//                   .primaryText,
//               surface: Provider.of<ThemeProvider>(context, listen: false)
//                   .colors
//                   .secondaryBackground,
//               onSurface: Provider.of<ThemeProvider>(context, listen: false)
//                   .colors
//                   .primaryText,
//             ),
//             dialogTheme: DialogThemeData(
//                 backgroundColor:
//                     Provider.of<ThemeProvider>(context, listen: false)
//                         .colors
//                         .secondaryBackground),
//           ),
//           child: child!,
//         );
//       },
//     );

//     if (picked != null && picked != _selectedTime) {
//       setState(() {
//         _selectedTime = picked;
//       });
//     }
//   }

//   void _onSubmit() {
//     if (_selectedTime != null) {
//       final provider =
//           Provider.of<AddTransactionProvider>(context, listen: false);
//       provider.selectReminder(_selectedTime!);
//       GoRouter.of(context).pop();
//     }
//   }

//   String _formatTime(TimeOfDay time) {
//     final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
//     final minute = time.minute.toString().padLeft(2, '0');
//     final period = time.period == DayPeriod.am ? 'AM' : 'PM';
//     return '$hour:$minute $period';
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Provider.of<ThemeProvider>(context, listen: false).colors;

//     return Container(
//       decoration: BoxDecoration(
//         color: theme.secondaryBackground,
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(12.r),
//           topRight: Radius.circular(12.r),
//         ),
//       ),
//       child: SafeArea(
//         top: false,
//         child: Container(
//           padding: EdgeInsets.symmetric(
//             horizontal: 16.w,
//             vertical: 16.h,
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               // Drag handle
//               Container(
//                 width: 50.w,
//                 height: 4.h,
//                 decoration: BoxDecoration(
//                   color: theme.alternate,
//                   borderRadius: BorderRadius.circular(50.r),
//                 ),
//               ),

//               16.hb,

//               // Title and Close button
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   AppText(
//                     text: 'Select Time',
//                     fontSize: 18.sp,
//                     fontWeight: FontWeight.w600,
//                     color: theme.primaryText,
//                   ),
//                   IconButton(
//                     icon: Icon(
//                       Icons.close,
//                       size: 24.sp,
//                       color: theme.secondaryText,
//                     ),
//                     onPressed: () => GoRouter.of(context).pop(),
//                   ),
//                 ],
//               ),

//               20.hb,

//               // Selected Time Display
//               Container(
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   color: theme.primaryBackground,
//                   borderRadius: BorderRadius.circular(10.r),
//                 ),
//                 padding: EdgeInsets.all(16.r),
//                 child: Column(
//                   children: [
//                     AppText(
//                       text: 'Selected Time',
//                       fontSize: 14.sp,
//                       fontWeight: FontWeight.w500,
//                       color: theme.secondaryText,
//                     ),
//                     8.hb,
//                     AppText(
//                       text: _selectedTime != null
//                           ? _formatTime(_selectedTime!)
//                           : 'No time selected',
//                       fontSize: 24.sp,
//                       fontWeight: FontWeight.w600,
//                       color: theme.primary,
//                     ),
//                   ],
//                 ),
//               ),

//               20.hb,

//               // Time Picker Button
//               AppFilledButton(
//                 text: "Choose Time",
//                 onTap: _showTimePicker,
//               ),

//               20.hb,

//               // Set Time Button
//               AppFilledButton(
//                 text: "Set Time",
//                 onTap: _onSubmit,
//               ),

//               8.hb, // Extra bottom padding
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // Extension for TimeOfDay to get hour in 12-hour format
// extension TimeOfDayExtension on TimeOfDay {
//   int get hourOfPeriod {
//     return hour % 12 == 0 ? 12 : hour % 12;
//   }
// }
