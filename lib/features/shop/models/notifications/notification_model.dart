import 'package:easyriz/utils/formatters/formatter.dart';

class NotificationModel {
  final String? id;
  final String userId;
  final String title;
  final String body;
  final bool isRead;
  final DateTime? createdAt;
  // 'order_status_update' | 'new_order' | null for generic notifications
  final String? type;
  final String? orderId;

  const NotificationModel({
    this.id,
    required this.userId,
    required this.title,
    required this.body,
    this.isRead = false,
    this.createdAt,
    this.type,
    this.orderId,
  });

  static NotificationModel empty() => const NotificationModel(userId: '', title: '', body: '');

  String get formattedCreatedAt => EasyRFormatter.formatDate(createdAt);

  NotificationModel copyWith({bool? isRead}) => NotificationModel(
        id: id,
        userId: userId,
        title: title,
        body: body,
        isRead: isRead ?? this.isRead,
        createdAt: createdAt,
        type: type,
        orderId: orderId,
      );

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'title': title,
        'body': body,
        'isRead': isRead,
        'createdAt': createdAt?.toIso8601String(),
        'type': type,
        'orderId': orderId,
      };

  factory NotificationModel.fromSnapshot(Map<String, dynamic> data) => NotificationModel(
        id: data['id']?.toString(),
        userId: data['user_id'] ?? '',
        title: data['title'] ?? '',
        body: data['body'] ?? '',
        isRead: data['read'] ?? false,
        createdAt: data['created_at'] != null ? DateTime.parse(data['created_at']) : null,
        type: data['type'],
        orderId: data['order_id']?.toString(),
      );
}
