class ReviewModel {
  final String? id;
  final String productId;
  final String userId;
  final String orderId;
  final int rating;
  final String? comment;
  final DateTime? createdAt;
  final String? replyText;
  final DateTime? replyAt;
  final String? replyBy;

  // Joined fields (not stored in reviews table)
  final String? username;
  final String? profileImage;

  ReviewModel({
    this.id,
    required this.productId,
    required this.userId,
    required this.orderId,
    required this.rating,
    this.comment,
    this.createdAt,
    this.replyText,
    this.replyAt,
    this.replyBy,
    this.username,
    this.profileImage,
  });

  Map<String, dynamic> toMap() => {
    'productId': productId,
    'userId': userId,
    'orderId': orderId,
    'rating': rating,
    'comment': comment,
  };

  factory ReviewModel.fromSnapshot(Map<String, dynamic> data) {
    return ReviewModel(
      id: data['id']?.toString(),
      productId: data['productId'] as String,
      userId: data['userId'] as String,
      orderId: data['orderId'] as String,
      rating: (data['rating'] as num).toInt(),
      comment: data['comment'] as String?,
      createdAt: data['createdAt'] != null ? DateTime.tryParse(data['createdAt'] as String) : null,
      replyText: data['replyText'] as String?,
      replyAt: data['replyAt'] != null ? DateTime.tryParse(data['replyAt'] as String) : null,
      replyBy: data['replyBy'] as String?,
      username: data['username'] as String?,
      profileImage: data['profileImage'] as String?,
    );
  }
}
