import 'package:easyriz/utils/formatters/formatter.dart';

class NotificationModel {
  final String? id;
  final String userId;
  final String title;
  final String body;
  final bool isRead;
  final DateTime? createdAt;

  const NotificationModel({
    this.id,
    required this.userId,
    required this.title,
    required this.body,
    this.isRead = false,
    this.createdAt,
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
      );

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'title': title,
        'body': body,
        'isRead': isRead,
        'createdAt': createdAt?.toIso8601String(),
      };

  factory NotificationModel.fromSnapshot(Map<String, dynamic> data) => NotificationModel(
        id: data['id']?.toString(),
        userId: data['user_id'] ?? '',
        title: data['title'] ?? '',
        body: data['body'] ?? '',
        isRead: data['read'] ?? false,
        createdAt: data['created_at'] != null ? DateTime.parse(data['created_at']) : null,
      );
}
