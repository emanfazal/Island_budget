import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/features/auth/domain/usecases/signup.dart';
import 'package:spender/features/auth/presentation/providers/fcm_token_provider.dart';
import 'package:spender/features/profile/presentation/providers/device_info_provider.dart';
import 'package:spender/helpers/notifications/notification_helper.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/router/paths.dart';

class SignupProvider extends ChangeNotifier {
  Future<void> signup({
    required BuildContext context,
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final user = UserModel(
        name: name,
        email: email,
      );
      final signupUsecase = sl<SignupUsecase>();

      final input =
          SignupUsecaseInput(email: email, password: password, user: user);
      await signupUsecase(input);
      if (!context.mounted) return;

      final notificationServices = NotificationServices();
      String? token = await notificationServices.getToken();
      if (!context.mounted) return;
      await context
          .read<SetFcmTokenProvider>()
          .setFcmToken(context: context, token: token ?? "");
      if (!context.mounted) return;
      final deviceinfoProvider =
          Provider.of<DeviceInfoProvider>(context, listen: false);
      await deviceinfoProvider.getDeviceInfo(context);
      if (!context.mounted) return;
      GoRouter.of(context).go(RoutePaths.bottomNavbar);
    } on MessageException {
      rethrow;
    }
  }
}
