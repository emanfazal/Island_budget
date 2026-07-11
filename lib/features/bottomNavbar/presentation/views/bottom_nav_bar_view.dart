// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/bottomNavbar/presentation/providers/bottom_navbar_provider.dart';
import 'package:spender/features/history/presentation/views/history_view.dart';
import 'package:spender/features/home/presentation/views/home_view.dart';
import 'package:spender/features/profile/presentation/views/profile_view.dart';
import 'package:spender/features/report/presentation/views/report_view.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';
import 'package:tabler_icons/tabler_icons.dart';

class BottomNavBarView extends StatefulWidget {
  const BottomNavBarView({super.key});

  @override
  State<BottomNavBarView> createState() => _BottomNavBarViewState();
}

class _BottomNavBarViewState extends State<BottomNavBarView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 100), () {
      Provider.of<BottomNavbarProvider>(context, listen: false)
          .selectTab(context: context, tab: HomeTabs.home);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Consumer<BottomNavbarProvider>(
      builder: (context, provider, child) => Scaffold(
        backgroundColor: theme.primaryBackground,
        body: _buildSelectedTab(provider.selectedTab),
        extendBody: true,
        floatingActionButton: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: Theme(
            data: Theme.of(context)
                .copyWith(splashFactory: NoSplash.splashFactory),
            child: FloatingActionButton(
              backgroundColor: theme.primary,
              shape: const CircleBorder(),
              elevation: 0,
              child: Icon(Icons.add, color: theme.primaryText),
              onPressed: () {
                GoRouter.of(context).push(RoutePaths.addTransactionSelection);
              },
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: AnimatedBottomNavigationBar.builder(
          height: 70.h,
          itemCount: 4,
          tabBuilder: (int index, bool isActive) {
            return Column(
              children: [
                Container(
                  width: 24.w,
                  height: 2.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        isActive ? theme.success : Colors.transparent,
                        isActive ? theme.primary : Colors.transparent,
                      ],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(1.0, 0.0),
                      end: AlignmentDirectional(-1.0, 0),
                    ),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                SizedBox(height: 10.h),
                Icon(
                  [
                    TablerIcons.home,
                    TablerIcons.chart_pie,
                    TablerIcons.chart_bar,
                    TablerIcons.user,
                  ][index],
                  color: isActive ? theme.primary : theme.secondaryText,
                ),
                SizedBox(height: 4.h),
                AppText(
                  text: [
                    AppLocalizations.of(context)!.home,
                    AppLocalizations.of(context)!.report,
                    AppLocalizations.of(context)!.history,
                    AppLocalizations.of(context)!.profile,
                  ][index],
                  color: isActive ? theme.primary : theme.secondaryText,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ],
            );
          },
          splashSpeedInMilliseconds: 0,
          backgroundColor: theme.secondaryBackground,
          activeIndex: provider.homeTabs.indexOf(provider.selectedTab),
          notchSmoothness: NotchSmoothness.defaultEdge,
          gapLocation: GapLocation.center,
          leftCornerRadius: 0,
          rightCornerRadius: 0,
          hideAnimationCurve: Curves.linear,
          onTap: (index) {
            provider.selectTab(context: context, tab: provider.homeTabs[index]);
          },
        ),
      ),
    );
  }

  Widget _buildSelectedTab(HomeTabs selectedTab) {
    switch (selectedTab) {
      case HomeTabs.home:
        return const HomeView();
      case HomeTabs.search:
        return const ReportView();
      case HomeTabs.favourites:
        return const HistoryView();
      case HomeTabs.more:
        return const ProfileView();
    }
  }
}
