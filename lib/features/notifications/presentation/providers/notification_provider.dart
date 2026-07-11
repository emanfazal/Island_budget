import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:spender/features/notifications/domain/model/notification_model.dart';
import 'package:spender/features/notifications/domain/usecases/get_notofications.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class NotificationProvider extends ChangeNotifier {
  List<NotificationModel> todayNotifications = [];
  List<NotificationModel> yesterdayNotifications = [];
  List<NotificationModel> olderNotifications = [];

  Future<void> getNotifications() async {
    try {
      final getNotificationUsecase = sl<GetNotoficationsUsecase>();
      final input = GetNotoficationsUsecaseInput(filters: [
        QueryFilterModel(
            field: "userId",
            operator: "isEqualTo",
            value: FirebaseAuth.instance.currentUser?.uid)
      ]);
      final output = await getNotificationUsecase(input);
      final notifications = output.notifications;
      todayNotifications = notifications
          .where((element) =>
              element.recieveAt?.toDate().day == DateTime.now().day)
          .toList();
      todayNotifications.sort((a, b) => b.recieveAt!.compareTo(a.recieveAt!));
      yesterdayNotifications = notifications
          .where((element) =>
              element.recieveAt?.toDate().day == DateTime.now().day - 1)
          .toList();
      yesterdayNotifications
          .sort((a, b) => b.recieveAt!.compareTo(a.recieveAt!));
      olderNotifications = notifications
          .where((element) =>
              element.recieveAt!.toDate().day < DateTime.now().day - 2)
          .toList();
      olderNotifications.sort((a, b) => b.recieveAt!.compareTo(a.recieveAt!));
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }
}
