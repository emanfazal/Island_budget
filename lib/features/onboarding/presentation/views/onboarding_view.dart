// replace with your actual Welcome screen import

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:spender/common/widgets/app_text.dart';
import 'package:spender/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:spender/features/onboarding/presentation/widgets/onboarding_content_widget.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/l10n/app_localizations.dart';
import 'package:spender/util/router/paths.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    final isLastPage = _currentPage == 2;

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: theme.secondaryBackground,
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            children: [
              OnboardingContentWidget(
                theme: theme,
                image:
                    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/assets-3ajpcu/assets/6kth65qlc6lr/Screenshot_2025-02-28_142320-removebg-preview.png',
                title: AppLocalizations.of(context)!.titleOnbOne,
                subtitle: AppLocalizations.of(context)!.subTitleOnbOne,
              ),
              OnboardingContentWidget(
                theme: theme,
                image:
                    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/assets-3ajpcu/assets/yhtmr0xx3m6w/Screenshot_2025-02-28_142331-removebg-preview.png',
                title: AppLocalizations.of(context)!.titleOnbTwo,
                subtitle: AppLocalizations.of(context)!.subTitleOnbTwo,
              ),
              OnboardingContentWidget(
                theme: theme,
                image:
                    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/assets-3ajpcu/assets/4d6p5ixezlkt/Screenshot_2025-02-28_142443-removebg-preview.png',
                title: AppLocalizations.of(context)!.titleOnbThree,
                subtitle: AppLocalizations.of(context)!.subTitleOnbThree,
              ),
            ],
          ),

          /// Page indicator
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 110.0),
              child: SmoothPageIndicator(
                controller: _pageController,
                count: 3,
                effect: ExpandingDotsEffect(
                  radius: 8,
                  dotWidth: 8,
                  dotHeight: 8,
                  dotColor: theme.secondaryText.withValues(alpha: 0.3),
                  activeDotColor: theme.primary,
                ),
              ),
            ),
          ),

          /// Bottom button
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14.0, vertical: 20.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primary,
                  minimumSize: const Size.fromHeight(44),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                onPressed: () {
                  if (isLastPage) {
                    final onboardProvider =
                        Provider.of<OnboardingProvider>(context, listen: false);
                    onboardProvider.setSeenOnboarding();
                    GoRouter.of(context).go(RoutePaths.welcome);
                  } else {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.ease,
                    );
                  }
                },
                child: AppText(
                  text: isLastPage
                      ? AppLocalizations.of(context)!.getStarted
                      : AppLocalizations.of(context)!.next,
                  color: theme.primaryText,
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
