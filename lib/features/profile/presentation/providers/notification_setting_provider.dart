import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:spender/features/profile/domain/models/notification_setting_model.dart';
import 'package:spender/features/profile/domain/usecases/get_notification_setting.dart';
import 'package:spender/features/profile/domain/usecases/set_notification_setting.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class NotificationSettingProvider extends ChangeNotifier {
  NotificationSettingModel notificationSetting = NotificationSettingModel();

  void updateNewOffer(bool value) {
    notificationSetting = notificationSetting.copyWith(newOffer: value);
    notifyListeners();
    updateNotificationSetting(notificationSetting);
  }

  void updateNews(bool value) {
    notificationSetting = notificationSetting.copyWith(news: value);
    notifyListeners();
    updateNotificationSetting(notificationSetting);
  }

  void updatePromotion(bool value) {
    notificationSetting = notificationSetting.copyWith(promotion: value);
    notifyListeners();
    updateNotificationSetting(notificationSetting);
  }

  void updateCommunity(bool value) {
    notificationSetting = notificationSetting.copyWith(community: value);
    notifyListeners();
    updateNotificationSetting(notificationSetting);
  }

  void updateEmail(bool value) {
    notificationSetting = notificationSetting.copyWith(email: value);
    notifyListeners();
    updateNotificationSetting(notificationSetting);
  }

  void updateWhatsapp(bool value) {
    notificationSetting = notificationSetting.copyWith(whatsapp: value);
    notifyListeners();
    updateNotificationSetting(notificationSetting);
  }

  Future<void> updateNotificationSetting(NotificationSettingModel value) async {
    try {
      final setNotificationSettingUsecase = sl<SetNotificationSettingUsecase>();
      final output = await setNotificationSettingUsecase(
          SetNotificationSettingUsecaseInput(notificationSetting: value));
      notificationSetting = output.notificationSetting;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  Future<void> getNotificationSetting() async {
    try {
      final getNotificationSettingUsecase = sl<GetNotificationSettingUsecase>();
      final output = await getNotificationSettingUsecase(
          GetNotificationSettingUsecaseInput(filters: [
        QueryFilterModel(
            field: "userId",
            operator: "isEqualTo",
            value: FirebaseAuth.instance.currentUser?.uid)
      ]));
      notificationSetting = output.notificationSetting;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }
}
