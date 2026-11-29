import 'dart:io' show Platform;

import 'package:easyriz/data/repositories/notification/notification_repository.dart';
import 'package:easyriz/features/shop/models/notifications/notification_model.dart';
import 'package:easyriz/routes/base_routes.dart';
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

    // Tap while app is in background (not killed)
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);

    // Tap from killed state (cold start)
    _messaging.getInitialMessage().then((message) {
      if (message != null) _handleNotificationTap(message);
    });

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
        if (token != null) {
          final userId = Supabase.instance.client.auth.currentUser?.id;
          EasyRLoggerHelper.info('FCM token registered for userId=$userId (token omitted)');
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

  Future<void> clearAll() async {
    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) return;
    await NotificationRepository.instance.clearAll(userId);
    notifications.clear();
    unreadCount.value = 0;
  }

  /// Navigate to the right order screen based on notification type.
  /// 'new_order' → admin order details (retailer)
  /// 'order_status_update' or any other → shopper order details
  void navigateToOrder(String orderId, {String? type}) {
    if (type == 'new_order') {
      Get.toNamed(BaseRoutes.adminOrderDetailsById, arguments: orderId);
    } else {
      Get.toNamed(BaseRoutes.userOrderDetails, arguments: orderId);
    }
  }

  void _handleForegroundMessage(RemoteMessage message) {
    final notification = message.notification;
    if (notification == null) return;

    final orderId = message.data['orderId'] as String?;
    final type = message.data['type'] as String?;
    // payload encodes navigation target so local-notification tap can route correctly
    final payload = (type != null && orderId != null) ? '$type:$orderId' : null;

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
      payload: payload,
    );

    unreadCount.value = unreadCount.value + 1;
  }

  void _handleNotificationTap(RemoteMessage message) {
    final orderId = message.data['orderId'] as String?;
    final type = message.data['type'] as String?;
    if (orderId != null && orderId.isNotEmpty) {
      navigateToOrder(orderId, type: type);
    }
  }

  void _initLocalNotifications() {
    if (kIsWeb) return;
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    const initSettings = InitializationSettings(android: androidSettings, iOS: iosSettings);
    _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (details) {
        final payload = details.payload;
        if (payload != null && payload.isNotEmpty) {
          final sep = payload.indexOf(':');
          if (sep > 0 && sep < payload.length - 1) {
            navigateToOrder(payload.substring(sep + 1), type: payload.substring(0, sep));
          }
        }
      },
    );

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
}
