import 'dart:convert';
import 'dart:math';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

import '../firebase_options.dart';

class NotificationConfiguration {
  NotificationConfiguration._();

  static bool _kIsFlutterLocalNotificationsInitialized = false;
  static String kNotificationTitle = "";
  static final FlutterLocalNotificationsPlugin
      _kFlutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  

  static Future<void> initialize({bool isFromForeground = true}) async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    if (_kIsFlutterLocalNotificationsInitialized) {
      return;
    }
    const initializationSettingsAndroid = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const initializationSettingsIOS = DarwinInitializationSettings();
    const initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );
    await _kFlutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: onSelectNotification,
    );

    ///Background Notifications
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    if (isFromForeground) {
      forGroundMessage();

      FirebaseMessaging.onMessage.listen((message) {
        debugPrint(
            "--------------------------On Message function called--------");
        if (kNotificationTitle == message.notification!.title) {
          return;
        }
        int randomNumber = 0;
        final Random random = Random();
        randomNumber = 1000 + random.nextInt(9000);
        debugPrint("${message.notification!}");
        showNotification(
          id: randomNumber,
          title: message.notification!.title ?? "",
          description: message.notification!.body ?? "",
          payload: jsonEncode(message.data),
        );
      });
    }
    _kIsFlutterLocalNotificationsInitialized = true;
    String? token = await FirebaseMessaging.instance.getToken();
    debugPrint("FCM Token: $token");
  }

  static Future forGroundMessage() async {
    ///Foreground Notification
    debugPrint("--------forGroundMessage message function called--1-");
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: false,
      badge: false,
      sound: false,
    );
    debugPrint("--------forGroundMessage message function called--2-");
  }

  static NotificationDetails notificationDetails() {
    const androidDetails = AndroidNotificationDetails(
      "channelId",
      "channelName",
      playSound: true,
      channelDescription: "Description",
      priority: Priority.max,
      importance: Importance.max,
    );
    const iosDetails = DarwinNotificationDetails(
      presentSound: true,
      presentAlert: true,
      presentBadge: true,
    );
    return const NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );
  }

  static void showNotification({
    required int id,
    String title = "",
    String description = "",
    String? payload,
  }) async {
    kNotificationTitle = title;
    await _kFlutterLocalNotificationsPlugin.show(
      id,
      title,
      description,
      notificationDetails(),
      payload: payload,
    );
  }

  static Future<void> onSelectNotification(
      NotificationResponse notificationResponse) async {
    debugPrint(
        "=============> On notification tap ${notificationResponse.payload}");
    if (notificationResponse.payload == null ||
        (notificationResponse.payload != null &&
            notificationResponse.payload!.isEmpty)) {
      return;
    }
    Map<String, dynamic> data = jsonDecode(notificationResponse.payload!);
    if (data["mobile_route"] != null) {
      String routeEntry = data["mobile_route"] ?? "";
      if (routeEntry.isNotEmpty) {
        Get.toNamed("/$routeEntry");
      }
    }
  }
   static Future<String?> getFcmToken() async {
    if (!_kIsFlutterLocalNotificationsInitialized) {
      await initialize();
    }
    String? token = await FirebaseMessaging.instance.getToken();
    debugPrint("Retrieved FCM Token: $token");
    return token;
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await NotificationConfiguration.initialize(
    isFromForeground: false,
  );
  if (NotificationConfiguration.kNotificationTitle ==
      message.notification!.title) {
    return;
  }
  int randomNumber = 0;
  final Random random = Random();
  randomNumber = 1000 + random.nextInt(9000);
  NotificationConfiguration.showNotification(
    id: randomNumber,
    title: message.notification!.title ?? "",
    description: message.notification!.body ?? "",
    payload: jsonEncode(message.data),
  );
  debugPrint(
      "=============> this the background firebase notification service");
}
