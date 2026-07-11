import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/add_reminder/presentation/providers/add_reminder_provider.dart';
import 'package:spender/features/home/presentation/widgets/reminder_card_widget.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:tabler_icons/tabler_icons.dart';

class DueAndRemainderCardSlider extends StatefulWidget {
  const DueAndRemainderCardSlider({super.key});

  @override
  State<DueAndRemainderCardSlider> createState() =>
      _DueAndRemainderCardSliderState();
}

class _DueAndRemainderCardSliderState extends State<DueAndRemainderCardSlider> {
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;

    return Consumer<AddReminderProvider>(
      builder: (context, provider, child) {
        final reminders = provider.reminders;

        /// If reminders list is empty → Show Add Reminder card
        if (reminders.isEmpty) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            height: 120.h,
            width: 1.sw,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              color: theme.primaryBackground,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 30.h,
                  width: 30.h,
                  decoration: BoxDecoration(
                    color: theme.alternate,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    TablerIcons.plus,
                    color: theme.primaryText,
                    size: 24.sp,
                  ),
                ),
                10.hb,
                AppText(
                  text: AppLocalizations.of(context)!.addReminder,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: theme.primaryText,
                ),
              ],
            ),
          );
        }

        /// Reminders available → Show Carousel Slider
        return CarouselSlider.builder(
          itemCount: reminders.length,
          carouselController: _controller,
          itemBuilder: (context, index, realIndex) {
            final reminder = reminders[index];

            return ReminderCardWidget(
              reminder: reminder,
            );
          },
          options: CarouselOptions(

            height: 100.h,
            viewportFraction: 0.76,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            autoPlayAnimationDuration: const Duration(milliseconds: 900),
            scrollPhysics:const AlwaysScrollableScrollPhysics(),
          ),
        );
      },
    );
  }
}
