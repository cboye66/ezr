import 'dart:io' show Platform;

import 'package:easyriz/data/repositories/notification/notification_repository.dart';
import 'package:easyriz/features/shop/models/notifications/notification_model.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Background messages are handled by the OS; local notification not needed here.
}

class NotificationController extends GetxController {
  static NotificationController get instance => Get.find();

  final _messaging = FirebaseMessaging.instance;
  final _localNotifications = FlutterLocalNotificationsPlugin();

  final RxList<NotificationModel> notifications = <NotificationModel>[].obs;
  final RxInt unreadCount = 0.obs;

  @override
  void onInit() {
    _initLocalNotifications();
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    super.onInit();
  }

  Future<void> requestPermissionAndRegisterToken() async {
    if (kIsWeb) return;

    try {
      final settings = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      EasyRLoggerHelper.info('FCM permission status: ${settings.authorizationStatus}');

      if (settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional) {
        final token = await _messaging.getToken();
        EasyRLoggerHelper.info('FCM token: $token');
        if (token != null) {
          final userId = Supabase.instance.client.auth.currentUser?.id;
          EasyRLoggerHelper.info('FCM userId: $userId');
          if (userId != null) {
            final platform = Platform.isIOS ? 'ios' : 'android';
            await NotificationRepository.instance.saveDeviceToken(userId, token, platform);
            EasyRLoggerHelper.info('FCM token saved for userId=$userId platform=$platform');
          }
        }

        _messaging.onTokenRefresh.listen((newToken) async {
          final userId = Supabase.instance.client.auth.currentUser?.id;
          if (userId != null) {
            final platform = Platform.isIOS ? 'ios' : 'android';
            await NotificationRepository.instance.saveDeviceToken(userId, newToken, platform);
          }
        });
      }
    } catch (e) {
      EasyRLoggerHelper.error('requestPermissionAndRegisterToken: $e');
    }
  }

  Future<void> removeTokenOnSignOut() async {
    if (kIsWeb) return;
    try {
      final userId = Supabase.instance.client.auth.currentUser?.id;
      final token = await _messaging.getToken();
      if (userId != null && token != null) {
        await NotificationRepository.instance.removeDeviceToken(userId, token);
      }
    } catch (e) {
      EasyRLoggerHelper.error('removeTokenOnSignOut: $e');
    }
  }

  Future<void> loadNotifications() async {
    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) return;
    notifications.value = await NotificationRepository.instance.fetchNotifications(userId);
    unreadCount.value = notifications.where((n) => !n.isRead).length;
  }

  Future<void> markAllRead() async {
    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) return;
    await NotificationRepository.instance.markAllRead(userId);
    notifications.value = notifications.map((n) => n.copyWith(isRead: true)).toList();
    unreadCount.value = 0;
  }

  void _initLocalNotifications() {
    if (kIsWeb) return;
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    const initSettings = InitializationSettings(android: androidSettings, iOS: iosSettings);
    _localNotifications.initialize(initSettings);

    // Android 8+ notification channel
    const channel = AndroidNotificationChannel(
      'easyriz_default',
      'EasyRiz Notifications',
      description: 'Order and shop notifications',
      importance: Importance.high,
    );
    _localNotifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  void _handleForegroundMessage(RemoteMessage message) {
    final notification = message.notification;
    if (notification == null) return;

    _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'easyriz_default',
          'EasyRiz Notifications',
          channelDescription: 'Order and shop notifications',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );

    unreadCount.value = unreadCount.value + 1;
  }
}
