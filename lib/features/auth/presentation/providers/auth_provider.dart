import 'package:flutter/material.dart';

enum AuthTabEnum { signin, signup }

class AuthProvider extends ChangeNotifier {
  AuthTabEnum tab = AuthTabEnum.signin;
  void changeTab(AuthTabEnum value) {
    tab = value;
    notifyListeners();
  }

  bool isSelectedTab(AuthTabEnum value) => tab == value;
}
