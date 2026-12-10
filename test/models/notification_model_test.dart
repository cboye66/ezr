import 'package:easyriz/features/shop/models/notifications/notification_model.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _snapshotMap({
  String id = 'notif-1',
  String userId = 'u1',
  String title = 'Order shipped',
  String body = 'Your order is on the way',
  bool read = false,
  String? createdAt = '2026-06-01T10:00:00.000',
  String? type = 'order_status_update',
  String? orderId = 'ord-99',
}) =>
    {
      'id': id,
      'user_id': userId,
      'title': title,
      'body': body,
      'read': read,
      'created_at': createdAt,
      'type': type,
      'order_id': orderId,
    };

void main() {
  group('NotificationModel.empty()', () {
    test('creates with empty userId, title, and body', () {
      final n = NotificationModel.empty();
      expect(n.userId, '');
      expect(n.title, '');
      expect(n.body, '');
    });

    test('isRead defaults to false', () {
      expect(NotificationModel.empty().isRead, isFalse);
    });

    test('id is null', () {
      expect(NotificationModel.empty().id, isNull);
    });
  });

  group('NotificationModel.fromSnapshot', () {
    test('restores all standard fields', () {
      final n = NotificationModel.fromSnapshot(_snapshotMap());
      expect(n.id, 'notif-1');
      expect(n.userId, 'u1');
      expect(n.title, 'Order shipped');
      expect(n.body, 'Your order is on the way');
      expect(n.isRead, isFalse);
      expect(n.type, 'order_status_update');
      expect(n.orderId, 'ord-99');
      expect(n.createdAt, DateTime(2026, 6, 1, 10, 0, 0));
    });

    test('handles null createdAt', () {
      final n = NotificationModel.fromSnapshot(_snapshotMap(createdAt: null));
      expect(n.createdAt, isNull);
    });

    test('handles null type and orderId', () {
      final n = NotificationModel.fromSnapshot(
          _snapshotMap(type: null, orderId: null));
      expect(n.type, isNull);
      expect(n.orderId, isNull);
    });

    test('defaults isRead to false when key absent', () {
      final map = _snapshotMap()..remove('read');
      final n = NotificationModel.fromSnapshot(map);
      expect(n.isRead, isFalse);
    });

    test('defaults userId to empty string when key absent', () {
      final map = _snapshotMap()..remove('user_id');
      final n = NotificationModel.fromSnapshot(map);
      expect(n.userId, '');
    });

    test('handles integer orderId via toString', () {
      final map = _snapshotMap();
      map['order_id'] = 42;
      final n = NotificationModel.fromSnapshot(map);
      expect(n.orderId, '42');
    });
  });

  group('NotificationModel.toMap', () {
    final n = const NotificationModel(
      id: 'notif-1',
      userId: 'u1',
      title: 'New order',
      body: 'You have a new order',
      isRead: true,
      createdAt: null,
      type: 'new_order',
      orderId: 'ord-10',
    );

    test('contains all expected keys', () {
      final m = n.toMap();
      expect(m.containsKey('userId'), isTrue);
      expect(m.containsKey('title'), isTrue);
      expect(m.containsKey('body'), isTrue);
      expect(m.containsKey('isRead'), isTrue);
      expect(m.containsKey('createdAt'), isTrue);
      expect(m.containsKey('type'), isTrue);
      expect(m.containsKey('orderId'), isTrue);
    });

    test('does NOT include id (insert-side map)', () {
      expect(n.toMap().containsKey('id'), isFalse);
    });

    test('serializes isRead correctly', () {
      expect(n.toMap()['isRead'], isTrue);
    });

    test('createdAt is null when not set', () {
      expect(n.toMap()['createdAt'], isNull);
    });
  });

  group('NotificationModel.copyWith', () {
    const original = NotificationModel(
      userId: 'u1',
      title: 'T',
      body: 'B',
      isRead: false,
    );

    test('marks as read without changing other fields', () {
      final updated = original.copyWith(isRead: true);
      expect(updated.isRead, isTrue);
      expect(updated.title, 'T');
      expect(updated.userId, 'u1');
    });

    test('original remains unmodified', () {
      original.copyWith(isRead: true);
      expect(original.isRead, isFalse);
    });

    test('calling with no arguments returns equivalent object', () {
      final copy = original.copyWith();
      expect(copy.isRead, original.isRead);
      expect(copy.title, original.title);
    });
  });

  group('NotificationModel.formattedCreatedAt', () {
    test('returns non-empty string when createdAt is set', () {
      final n = NotificationModel(
        userId: 'u',
        title: 'T',
        body: 'B',
        createdAt: DateTime(2026, 3, 15, 9, 5),
      );
      expect(n.formattedCreatedAt, isNotEmpty);
      expect(n.formattedCreatedAt, contains('2026'));
    });

    test('falls back to current date string when createdAt is null', () {
      final n = NotificationModel.empty();
      expect(n.formattedCreatedAt, isNotEmpty);
    });
  });
}
