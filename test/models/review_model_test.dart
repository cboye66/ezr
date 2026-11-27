import 'package:easyriz/features/frontshop/models/review_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ReviewModel toMap', () {
    final review = ReviewModel(
      id: 'r1',
      productId: 'p1',
      userId: 'u1',
      orderId: 'o1',
      rating: 4,
      comment: 'Great product!',
      createdAt: DateTime(2024, 7, 1),
      replyText: 'Thank you!',
      replyAt: DateTime(2024, 7, 2),
      replyBy: 'ShopOwner',
      username: 'alice',
      profileImage: 'https://example.com/alice.png',
    );

    test('toMap excludes joined fields (username, profileImage)', () {
      final map = review.toMap();
      expect(map.containsKey('username'), isFalse);
      expect(map.containsKey('profileImage'), isFalse);
    });

    test('toMap excludes server-set fields (id, createdAt, reply fields)', () {
      final map = review.toMap();
      expect(map.containsKey('id'), isFalse);
      expect(map.containsKey('createdAt'), isFalse);
      expect(map.containsKey('replyText'), isFalse);
    });

    test('toMap includes required fields', () {
      final map = review.toMap();
      expect(map['productId'], 'p1');
      expect(map['userId'], 'u1');
      expect(map['orderId'], 'o1');
      expect(map['rating'], 4);
      expect(map['comment'], 'Great product!');
    });
  });

  group('ReviewModel fromSnapshot', () {
    final snapshot = {
      'id': 'r1',
      'productId': 'p1',
      'userId': 'u1',
      'orderId': 'o1',
      'rating': 4,
      'comment': 'Great product!',
      'createdAt': '2024-07-01T00:00:00.000',
      'replyText': 'Thank you!',
      'replyAt': '2024-07-02T00:00:00.000',
      'replyBy': 'ShopOwner',
      'username': 'alice',
      'profileImage': 'https://example.com/alice.png',
    };

    test('restores all fields', () {
      final r = ReviewModel.fromSnapshot(snapshot);
      expect(r.id, 'r1');
      expect(r.productId, 'p1');
      expect(r.userId, 'u1');
      expect(r.orderId, 'o1');
      expect(r.rating, 4);
      expect(r.comment, 'Great product!');
      expect(r.replyText, 'Thank you!');
      expect(r.replyBy, 'ShopOwner');
      expect(r.username, 'alice');
      expect(r.profileImage, 'https://example.com/alice.png');
    });

    test('parses createdAt as DateTime', () {
      final r = ReviewModel.fromSnapshot(snapshot);
      expect(r.createdAt, DateTime(2024, 7, 1));
    });

    test('parses replyAt as DateTime', () {
      final r = ReviewModel.fromSnapshot(snapshot);
      expect(r.replyAt, DateTime(2024, 7, 2));
    });

    test('handles null optional fields', () {
      final minimal = {
        'id': 'r2',
        'productId': 'p1',
        'userId': 'u1',
        'orderId': 'o1',
        'rating': 5,
        'comment': null,
        'createdAt': null,
        'replyText': null,
        'replyAt': null,
        'replyBy': null,
        'username': null,
        'profileImage': null,
      };
      final r = ReviewModel.fromSnapshot(minimal);
      expect(r.comment, isNull);
      expect(r.createdAt, isNull);
      expect(r.replyText, isNull);
      expect(r.replyAt, isNull);
      expect(r.username, isNull);
    });

    test('coerces numeric rating to int', () {
      final map = Map<String, dynamic>.from(snapshot);
      map['rating'] = 3.0; // num, not int
      final r = ReviewModel.fromSnapshot(map);
      expect(r.rating, 3);
      expect(r.rating, isA<int>());
    });
  });
}
