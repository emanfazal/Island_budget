import 'package:flutter/material.dart';

enum HomeTabs { home, search, favourites, more }

class BottomNavbarProvider extends ChangeNotifier {
  List<HomeTabs> homeTabs = [
    HomeTabs.home,
    HomeTabs.search,
    HomeTabs.favourites,
    HomeTabs.more,
  ];

  HomeTabs selectedTab = HomeTabs.home;
  void selectTab({required BuildContext context, required HomeTabs tab}) {
    selectedTab = tab;
    notifyListeners();
  }

  bool isTabActive(HomeTabs tab) => selectedTab == tab;
}
