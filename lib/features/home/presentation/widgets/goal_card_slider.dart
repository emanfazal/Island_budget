import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/extensions/num.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/goals/presentation/providers/goal_provider.dart';
import 'package:spender/features/home/presentation/widgets/goal_card_widget.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:tabler_icons/tabler_icons.dart';

class GoalCardSlider extends StatefulWidget {
  const GoalCardSlider({super.key});

  @override
  State<GoalCardSlider> createState() => _GoalCardSliderState();
}

class _GoalCardSliderState extends State<GoalCardSlider> {
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Consumer<GoalProvider>(
      builder: (context, provider, child) => provider.goals.isEmpty
          ? InkWell(
              splashColor: Colors.transparent,
              hoverColor: Colors.transparent,
              focusColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () {},
              child: Container(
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
                      text: AppLocalizations.of(context)!.noGoalsYet,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      color: theme.primaryText,
                    ),
                  ],
                ),
              ),
            )
          : CarouselSlider.builder(
              itemCount: provider.goals.length,
              carouselController: _controller,
              itemBuilder: (context, index, realIndex) => Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.5.w),
                child: InkWell(
                  splashColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () => GoRouter.of(context)
                      .push(RoutePaths.addGoal, extra: provider.goals[index]),
                  child: GoalCardWidget(
                    goal: provider.goals[index],
                  ),
                ),
              ),
              options: CarouselOptions(
                height: 120.h,
                viewportFraction: 0.83,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                autoPlayAnimationDuration: const Duration(milliseconds: 900),
                scrollPhysics: const BouncingScrollPhysics(),
              ),
            ),
    );
  }
}
