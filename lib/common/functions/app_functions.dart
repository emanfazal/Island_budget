import 'package:intl/intl.dart';

class AppFunctions {
  static String monthName(int month) {
    const months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec"
    ];
    return months[month - 1];
  }

  static String formatNumber(num value) {
    final formatter = NumberFormat('#,##0.00');
    return formatter.format(value);
  }

  static String getStreakLevel(int streak) {
    if (streak >= 365) return 'Expert';
    if (streak >= 90) return 'Elite';
    if (streak >= 60) return 'Focused';
    if (streak >= 30) return 'Disciplined';
    if (streak >= 7) return 'Consistent';
    return 'Beginner';
  }
}
