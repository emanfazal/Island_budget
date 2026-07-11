import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/provider/calender_date_select_provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/enums/app_enums.dart';

class CalanderRowSection extends StatefulWidget {
  final String screen;
  final List<TransactionModel> transactions;
  const CalanderRowSection(
      {required this.screen, required this.transactions, super.key});

  @override
  State<CalanderRowSection> createState() => _CalanderRowSectionState();
}

class _CalanderRowSectionState extends State<CalanderRowSection> {
  final List<String> _months = const [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec'
  ];

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToSelectedDate();
    });
  }

  @override
  void didUpdateWidget(CalanderRowSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToSelectedDate();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSelectedDate() {
    final provider =
        Provider.of<CalenderDateSelectProvider>(context, listen: false);

    final selectedDay = provider.selectedDate?.day ?? DateTime.now().day;

    // Calculate the position to scroll to
    final itemWidth = 42.w + 7.6.w; // card width + padding
    final selectedIndex = selectedDay - 1;
    final scrollPosition = (selectedIndex * itemWidth) -
        (MediaQuery.of(context).size.width / 2) +
        (itemWidth / 2);

    // Animate to the selected position
    _scrollController.animateTo(
      scrollPosition.clamp(0.0, _scrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  /// Calculate daily expense for a specific day
  double _getDailyExpense(int year, int month, int day) {
    // Filter transactions for the specific day and exclude income
    final dayTransactions = widget.transactions.where((transaction) {
      final transactionDate = transaction.date?.toDate() ?? DateTime.now();
      return transactionDate.year == year &&
          transactionDate.month == month &&
          transactionDate.day == day &&
          transaction.transactionType !=
              TransactionTypeEnum.income; // Exclude income transactions
    }).toList();

    // Sum all expenses for the day
    double totalExpense = 0;
    for (final transaction in dayTransactions) {
      totalExpense += transaction.amount!;
    }

    return totalExpense;
  }

  /// Format the amount for display
  String _formatAmount(double amount) {
    if (amount == 0) return '0';
    if (amount < 1000) return amount.toStringAsFixed(0);
    if (amount < 1000000) return '${(amount / 1000).toStringAsFixed(1)}K';
    return '${(amount / 1000000).toStringAsFixed(1)}M';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<CalenderDateSelectProvider>(
      builder: (context, provider, child) {
        final daysInMonth = _getDaysInMonth(
            provider.selectedMonthYear.year, provider.selectedMonthYear.month);

        return Container(
          width: 1.sw,
          height: 96.h,
          color: theme.secondaryBackground,
          child: Column(
            children: [
              /// HEADER
              InkWell(
                splashColor: Colors.transparent,
                hoverColor: Colors.transparent,
                focusColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () => provider.selectMonthYear(
                    context: context, screen: widget.screen),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          AppText(
                            text: '${AppLocalizations.of(context)!.timeLine}:',
                            color: theme.secondaryText,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          4.wb,
                          ShaderMask(
                            shaderCallback: (bounds) {
                              return LinearGradient(
                                colors: [theme.success,theme.primary], // Define your gradient colors here
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ).createShader(bounds);
                            },
                            child: AppText(
                              text: '${_months[provider.selectedMonthYear.month - 1]}, ${provider.selectedMonthYear.year}',
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.white, // Set the color to white so the gradient shows properly
                            ),
                          ),
                          2.wb,
                          Icon(Icons.chevron_right,
                              color: theme.primary, size: 18.r),
                        ],
                      ),
                      AppText(
                        text: AppLocalizations.of(context)!.all,
                        color: theme.primary,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              ),

              /// DATE SCROLLER
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  itemCount: daysInMonth,
                  itemBuilder: (context, index) {
                    final day = index + 1;
                    final isSelected = provider.selectedDate?.day == day &&
                        provider.selectedDate?.month ==
                            provider.selectedMonthYear.month &&
                        provider.selectedDate?.year ==
                            provider.selectedMonthYear.year;
                    final isToday = _isToday(provider, day);
                    final isFuture = _isFutureDate(provider, day);

                    // Calculate daily expense
                    final dailyExpense = _getDailyExpense(
                      provider.selectedMonthYear.year,
                      provider.selectedMonthYear.month,
                      day,
                    );

                    // Format the amount for display
                    final displayAmount = _formatAmount(dailyExpense);

                    return Padding(
                      padding: EdgeInsets.only(right: 7.6.w),
                      child: _CalendarDayCard(
                        day: day.toString().padLeft(2, '0'),
                        spend: displayAmount,
                        isActive: isToday,
                        isSelected: isSelected,
                        isInactive: isFuture,
                        hasExpense: dailyExpense > 0,
                        onTap: () {
                          if (!isFuture) {
                            provider.selectDate(
                                date: day,
                                context: context,
                                screen: widget.screen);
                            // Auto scroll will be triggered by didUpdateWidget
                          }
                        },
                      ),
                    );
                  },
                ),
              ),

              5.hb,
            ],
          ),
        );
      },
    );
  }

  int _getDaysInMonth(int year, int month) {
    return DateTime(year, month + 1, 0).day;
  }

  bool _isToday(CalenderDateSelectProvider provider, int day) {
    final now = DateTime.now();
    return day == now.day &&
        provider.selectedMonthYear.month == now.month &&
        provider.selectedMonthYear.year == now.year;
  }

  bool _isFutureDate(CalenderDateSelectProvider provider, int day) {
    final now = DateTime.now();
    final thisCardDate = DateTime(
      provider.selectedMonthYear.year,
      provider.selectedMonthYear.month,
      day,
    );
    return thisCardDate.isAfter(now);
  }
}

class _CalendarDayCard extends StatelessWidget {
  final String day;
  final String spend;
  final bool isActive;
  final bool isSelected;
  final bool isInactive;
  final bool hasExpense;
  final VoidCallback onTap;

  const _CalendarDayCard({
    required this.day,
    required this.spend,
    required this.isActive,
    required this.isSelected,
    required this.isInactive,
    required this.hasExpense,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 5.h),
        width: 42.w,
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: _getBorderColor(theme)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(
              text: day,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: _getDayTextColor(theme),
            ),
            AppText(
              text: spend,
              fontSize: 10.sp,
              color: _getSpendTextColor(theme),
              fontWeight: hasExpense ? FontWeight.w500 : FontWeight.w400,
            ),
          ],
        ),
      ),
    );
  }

  Color _getBorderColor(ThemeColors theme) {
    if (isSelected) return isInactive ? Colors.transparent : theme.primary;
    if (isActive) return theme.primary;
    return Colors.transparent;
  }

  Color _getDayTextColor(ThemeColors theme) {
    if (isSelected) return isInactive ? theme.secondaryText : theme.primary;
    return theme.primaryText;
  }

  Color _getSpendTextColor(ThemeColors theme) {
    if (isSelected) return theme.primaryText;
    return hasExpense ? theme.primaryText : theme.secondaryText;
  }
}
