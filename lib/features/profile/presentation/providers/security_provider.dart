import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/profile/presentation/providers/profile_provider.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class SecurityProvider extends ChangeNotifier {
  bool isTwoFactorEnabled = false;
  bool isBiometricEnabled = false;
  Future<void> setTwoFactorEnabled(
      {required BuildContext context, required bool value}) async {
    try {
      final profileProvider =
          Provider.of<ProfileProvider>(context, listen: false);
      await profileProvider.getUser(context);
      if (!context.mounted) return;
      await profileProvider.updateProfile(
          context: context,
          value: profileProvider.user!.copyWith(isTwoFactorEnabled: value));
      isTwoFactorEnabled = value;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  Future<void> setBiometricEnabled(
      {required BuildContext context, required bool value}) async {
    try {
      final profileProvider =
          Provider.of<ProfileProvider>(context, listen: false);
      await profileProvider.getUser(context);
      if (!context.mounted) return;
      await profileProvider.updateProfile(
          context: context,
          value: profileProvider.user!.copyWith(isBioMetricEnbled: value));
      isBiometricEnabled = value;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  Future<void> setValues(BuildContext context) async {
    try {
      final profileProvider =
          Provider.of<ProfileProvider>(context, listen: false);
      await profileProvider.getUser(context);
      if (!context.mounted) return;
      isTwoFactorEnabled = profileProvider.user!.isTwoFactorEnabled ?? false;
      isBiometricEnabled = profileProvider.user!.isBioMetricEnbled ?? false;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }
}
