import 'package:flutter/material.dart';
import 'package:spender/features/profile/domain/usecases/update_profile.dart';
import 'package:spender/features/profile/presentation/providers/profile_provider.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class SetFcmTokenProvider extends ChangeNotifier {
  Future<void> setFcmToken(
      {required BuildContext context, required String token}) async {
    try {
      final updateProfileUsecase = sl<UpdateProfileUsecase>();
      final profileProvider = ProfileProvider();
      if (!context.mounted) return;
      await profileProvider.getUser(context);
      await updateProfileUsecase(
        UpdateProfileUsecaseInput(
          user: profileProvider.user!.copyWith(token: token),
        ),
      );
    } on MessageException {
      rethrow;
    }
  }
}
