import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/features/auth/domain/usecases/google_signin.dart';
import 'package:spender/features/auth/presentation/providers/fcm_token_provider.dart';
import 'package:spender/features/profile/presentation/providers/device_info_provider.dart';
import 'package:spender/helpers/notifications/notification_helper.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/enums/app_enums.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/router/paths.dart';

class GoogleSigninProvider extends ChangeNotifier {
  Future<void> siginWithGoogle({
    required BuildContext context,
  }) async {
    try {
      final siginGoogleUsecase = sl<GoogleSigninUsecase>();
      final user = UserModel(signinType: SigninTypeEnum.google);
      final input = GoogleSigninUsecaseInput(user: user);
      await siginGoogleUsecase(input);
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
    } on MessageException {
      rethrow;
    }
  }
}
