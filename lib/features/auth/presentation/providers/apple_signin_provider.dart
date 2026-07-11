import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/features/auth/domain/usecases/apple_signin.dart';
import 'package:spender/features/auth/presentation/providers/fcm_token_provider.dart';
import 'package:spender/features/profile/presentation/providers/device_info_provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/helpers/notifications/notification_helper.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/router/paths.dart';
import 'package:spender/util/toast/toast.dart';

class AppleSigninProvider extends ChangeNotifier {
  Future<void> siginWithApple({
    required BuildContext context,
  }) async {
    final theme = Provider.of<ThemeProvider>(context, listen: false).colors;
    try {
      final loginGoogleUsecase = sl<AppleSigninUsecase>();
      final user = UserModel(signinType: SigninTypeEnum.apple);
      final input = AppleSigninUsecaseInput(user: user);
      await loginGoogleUsecase(input);
      if (!context.mounted) return;

      /// [TODO: add fcm token]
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
    } on MessageException catch (e) {
      showToast(
        msg: e.messageEnum.message(context),
        color: theme.error,
      );
    }
  }
}
