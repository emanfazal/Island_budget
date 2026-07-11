// ignore_for_file: non_constant_identifier_names

import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:googleapis_auth/auth_io.dart';
import 'package:http/http.dart' as http;
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/exceptions/message_exception.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint("Handling a background message: ${message.messageId}");
}

class NotificationServices {
  late final FirebaseMessaging _messaging;
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> requestAndRegisterNotification() async {
    _messaging = FirebaseMessaging.instance;
    NotificationSettings settings = await _messaging.requestPermission();

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

      initInfo();

      FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
        const AndroidNotificationDetails androidChannel =
            AndroidNotificationDetails(
          'high_importance_channel',
          'High Importance Notifications',
          importance: Importance.high,
          priority: Priority.high,
        );

        const NotificationDetails platformChannelSpecifics =
            NotificationDetails(
          android: androidChannel,
          iOS: DarwinNotificationDetails(),
        );

        final title = message.notification?.title ?? message.data['title'];
        final body = message.notification?.body ?? message.data['body'];

        if (Platform.isAndroid || Platform.isIOS) {
          await flutterLocalNotificationsPlugin.show(
            0,
            title ?? '',
            body ?? '',
            platformChannelSpecifics,
            payload: message.data['body'],
          );
        }
      });
    }
  }

  Future<String?> getToken() async {
    try {
      String? token = await FirebaseMessaging.instance.getToken();

      if (token == null) {
        // iOS sometimes needs extra time to fetch APNs token
        // ignore: inference_failure_on_instance_creation
        await Future.delayed(const Duration(seconds: 3));
        token = await FirebaseMessaging.instance.getToken();
      }

      if (token == null) {
        throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong,
        );
      }

      log("✅ FCM Token: $token");
      return token;
    } catch (e, stack) {
      log("🔥 Error getting FCM token: $e");
      log(stack.toString());
      throw MessageException(
        messageEnum: ExceptionMessagesEnum.somethingWentWrong,
      );
    }
  }

  final Map<String, dynamic> serviceAccountCredentials = {
    "type": "service_account",
    "project_id": "coral-cash-app",
    "private_key_id": "bd8cd64cdfbb713212b05b203f205ff6238faf7d",
    "private_key":
        "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC2uktzVaAxXYzx\nciOuL2spGV7Nh20az/h0MHmbWVARRsrWSgqRdVm8bgoN5ZiLcOcFJ2Ol8G3IkeQn\nAGu0zEFERYTl/i+Yq9yJ7xuC1v4AGxSeh7cdzXi6bLg6sLStT0oL9P7XBOgbM5rm\nYt4aXlY+/VcvKj5pass8YF6iGP6Z/lKkgUnid4UaAROjcVhPjkASYcNTRi4bXhFp\nths0znnR8PaxZgewWmcMo+pCyUImRqJMpuRt1HyTCwaSeSCIQB4wC0B5ZEsPZAE2\nadGVWmK3rQX63b15lS6x0ZE6AidWteQ3Hf/gXy29XkrzI1+LGc9G6MNgqdlV8gSD\n0JXvn0xLAgMBAAECggEADBDWHZoIV2olfeX7DCvuaArYUzr/jdcwwT9YMFVf75wc\nlbTS6NL2Z3ZerJc+EOsWHiWBM3piTW2wwpCJDCm2n5L1mRhFPVAP4n3K88NNh2VC\nYct1YH7qW2kFaz6y14TWT17QmxMkXnN0ZYUexF/5UvR4ltEzyNM381cruIls+m8P\nlfgEz9ED+1HYde1tgyi7WHjnnKpFURaitbFESBtyEwC9uWehcx09T7sYigxPo/1W\nqSMOiIztk2nd3BbxI5syTiAG4VfI7HkonEMJMeF6j/OJmF6xr20wS/Ltf0ntHdY/\nKlQV43JzwM45BKgXUSzpaYZn9BaVyEob7i368j2QfQKBgQDnbsl+aTKRWfvwu1DK\nX4+HSejcRBeuwZY4ZiYNihTW3ej+G2klEmvu1Sr2z9NVp6v5etFZq4YbyZD4jhGj\nUk2P8CBzrPkQTjaOlPLIFh8F8Sp5klrqxfS+HqUKFQ2Ix5z/9Y5KAObDdPSwziLw\nYcZqSGo81x/JUxVB4YA8WDgAjQKBgQDKH/EwjWwgL7fFxzaQck1t6IzGMZaODzd1\nX/d16IAvTiMy/o490mRnECOK4Z8wawZJMc2EKB3r35rPsseqBNt11B1CndLEbRx3\nA1SzA9nB6F8Fr0ZVC8cGtML3Wf5x6OesWUSv5WzPAuAaZzEA2Sezw8rHlIpG+Zxa\n+YQTLptmNwKBgQCQMd3HLkI8f+VSk1L+FFY4A9vbSW28C4/OKg7xhqP/UBo4INn9\nKCIpl5WCW/CfwK2M7nH7vbv8GjWCN/pTWRdMZF/D0vUHrMOfSLyP4ACKUj2Vq5OM\nDbS0tCE+S+m33C8850E1aKRfCcLfWkA4p6LZW68doyeB54sqFhcxAgI6jQKBgBQZ\naw2N8qOcuySSs81XYHW+e0k2IyeLQdONMHlsHlsV5RAsGg7xvgQ1qaMk3oSdD+n1\nZt9ucdND0Aw5VfuFMiGcbzBxq0TXKM546VJH3r6WkeRp0o+gdTEohn68Vz4Sj/8m\nfVsUcGaBfbGCc3AHKBiLLr37+mgmaDLvvv99UfyvAoGBAIdMJpzYQ4P8YWAfqOWp\nvAPA5FkN/JaiN4WtuSNa6fgKFzj2kfTi3z8x479s/coT/CG6lfWRayVcKnv2+CfV\nVwrkJHo7tVetZ+6Wv6nnxZnikgzocKQL6fXn20RGUUO3nrmgTILgt0fplCXUePlS\nn0/n3M1UlbCRP+qaLcNOrOoC\n-----END PRIVATE KEY-----\n",
    "client_email":
        "firebase-adminsdk-fbsvc@coral-cash-app.iam.gserviceaccount.com",
    "client_id": "106740032345772251380",
    "auth_uri": "https://accounts.google.com/o/oauth2/auth",
    "token_uri": "https://oauth2.googleapis.com/token",
    "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
    "client_x509_cert_url":
        "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-fbsvc%40coral-cash-app.iam.gserviceaccount.com",
    "universe_domain": "googleapis.com"
  };

  Future<String> getAccessToken() async {
    try {
      final accountCredentials =
          ServiceAccountCredentials.fromJson(serviceAccountCredentials);

      final authClient = await clientViaServiceAccount(accountCredentials,
          ['https://www.googleapis.com/auth/firebase.messaging']);

      final accessToken = authClient.credentials.accessToken;
      authClient.close();

      return accessToken.data;
    } on MessageException catch (e) {
      log(e.messageEnum.toString());
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  Future<void> sendPushMessage(
      String tokenReceiver, String body, String title) async {
    try {
      final accessToken = await getAccessToken();
      final uri = Uri.parse(
          "https://fcm.googleapis.com/v1/projects/coral-cash-app/messages:send");
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      };
      final payload = jsonEncode({
        'message': {
          'token': tokenReceiver,
          'notification': {'body': body, 'title': title},
          'data': {
            'click_action': 'FLUTTER_NOTIFICATION_CLICK',
            'status': 'done',
            'body': body,
            'title': title
          },
          'android': {
            'notification': {
              'channel_id': 'high_importance_channel',
            },
          },
        },
      });
      final response = await http.post(uri, headers: headers, body: payload);
      if (response.statusCode == 200) {
        log('Push notification sent successfully.');
      } else {
        log('Failed to send push notification. Status code: ${response.statusCode}');
        log('Response body: ${response.body}');
      }
    } catch (e) {
      if (kDebugMode) {
        print("error push notification");
      }
    }
  }

  void initInfo() {
    const androidInitialize =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iOSInitialize = DarwinInitializationSettings();
    const initializationSettings = InitializationSettings(
      android: androidInitialize,
      iOS: iOSInitialize,
    );

    flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }
}

class PushNotification {
  String? title;
  String? body;
  PushNotification({this.title, this.body});
}
