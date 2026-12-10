import 'package:easyriz/features/frontpersonalization/controllers/notification_controller.dart';
import 'package:flutter_test/flutter_test.dart';

// NotificationController cannot be instantiated in a unit test: its field
// initialisers call FirebaseMessaging.instance (requires Firebase.initializeApp
// and platform channels), and loadNotifications/markAllRead/clearAll read
// Supabase.instance.client directly (not the injectable sl<SupabaseClient>) and
// NotificationRepository.instance via Get.find. This pins that limitation so a
// future refactor (injecting the messaging/Supabase dependencies) makes it testable.
void main() {
  test('cannot be constructed without Firebase being initialised', () {
    expect(() => NotificationController(), throwsA(anything));
  });
}
