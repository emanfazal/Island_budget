import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/auth/domain/usecases/signin.dart';
import 'package:spender/features/auth/presentation/widgets/signin_bottom_sheet.dart';
import 'package:spender/features/profile/presentation/providers/device_info_provider.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/loading/loading.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class SigninProvider extends ChangeNotifier {
  bool isLoading = false;

  Future<bool> signin({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    // START loader
    isLoading = true;
    notifyListeners();

    // Show overlay loader
    loading(context);

    try {
      final signinUsecase = sl<SigninUsecase>();

      await signinUsecase(
        SigninUsecaseInput(email: email, password: password),
      );

      // SUCCESS → NAVIGATE
      await _postSigninFlow(context);

      return true;
    } on MessageException catch (e) {
      // STOP loader BEFORE showing any UI
      dismissLoading();
      isLoading = false;
      notifyListeners();

      // HANDLE account deleted separately
      if (e.messageEnum == ExceptionMessagesEnum.accountDeleted) {
        if (!context.mounted) return false;

        // SHOW bottom sheet after loader is dismissed
        await showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          isDismissible: false,
          enableDrag: false,
          builder: (_) => const AccountDeletedBottomSheet(),
        );

        return false;
      }

      rethrow;
    } finally {
      // Just in case, make sure loader is dismissed
      if (isLoading) {
        dismissLoading();
        isLoading = false;
        notifyListeners();
      }
    }
  }

  Future<void> _postSigninFlow(BuildContext context) async {
    if (!context.mounted) return;

    final deviceInfoProvider =
    Provider.of<DeviceInfoProvider>(context, listen: false);

    await deviceInfoProvider.getDeviceInfo(context);

    if (!context.mounted) return;

    context.go(RoutePaths.bottomNavbar);
  }
}

