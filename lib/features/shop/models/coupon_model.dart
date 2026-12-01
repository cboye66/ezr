import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';

class CouponModel {
  final String id;
  final String code;
  final String discountType; // 'percentage' | 'fixed'
  final double discountValue;
  final double minOrderAmount;
  final int? maxUses;
  final int useCount;
  final DateTime? expiresAt;
  final bool isActive;
  final String? createdBy; // userId of creator — null means admin-created (applies to all)

  // Restriction fields — null/empty means no restriction on that dimension
  final String? applicableShopId;
  final List<String> applicableProductIds;
  final List<String> applicableCategoryIds;
  final int? maxUsesPerUser;
  final double? maxDiscountAmount; // cap for percentage coupons

  const CouponModel({
    required this.id,
    required this.code,
    required this.discountType,
    required this.discountValue,
    this.minOrderAmount = 0,
    this.maxUses,
    this.useCount = 0,
    this.expiresAt,
    this.isActive = true,
    this.createdBy,
    this.applicableShopId,
    this.applicableProductIds = const [],
    this.applicableCategoryIds = const [],
    this.maxUsesPerUser,
    this.maxDiscountAmount,
  });

  factory CouponModel.fromMap(Map<String, dynamic> data) {
    List<String> parseStringList(dynamic raw) {
      if (raw == null) return [];
      return (raw as List<dynamic>).map((e) => e.toString()).toList();
    }

    return CouponModel(
      id: data['id'].toString(),
      code: data['code'] as String,
      discountType: data['discount_type'] as String? ?? 'percentage',
      discountValue: double.parse((data['discount_value'] ?? 0).toString()),
      minOrderAmount: double.parse((data['min_order_amount'] ?? 0).toString()),
      maxUses: data['max_uses'] as int?,
      useCount: (data['use_count'] as int?) ?? 0,
      expiresAt: data['expires_at'] != null ? DateTime.parse(data['expires_at'] as String) : null,
      isActive: (data['is_active'] as bool?) ?? true,
      createdBy: data['created_by'] as String?,
      applicableShopId: data['applicable_shop_id'] as String?,
      applicableProductIds: parseStringList(data['applicable_product_ids']),
      applicableCategoryIds: parseStringList(data['applicable_category_ids']),
      maxUsesPerUser: data['max_uses_per_user'] as int?,
      maxDiscountAmount: data['max_discount_amount'] != null
          ? double.parse(data['max_discount_amount'].toString())
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'code': code.trim().toUpperCase(),
      'discount_type': discountType,
      'discount_value': discountValue,
      'min_order_amount': minOrderAmount,
      'max_uses': maxUses,
      'expires_at': expiresAt?.toIso8601String(),
      'is_active': isActive,
      'created_by': createdBy,
      'applicable_shop_id': applicableShopId,
      'applicable_product_ids': applicableProductIds.isEmpty ? null : applicableProductIds,
      'applicable_category_ids': applicableCategoryIds.isEmpty ? null : applicableCategoryIds,
      'max_uses_per_user': maxUsesPerUser,
      'max_discount_amount': maxDiscountAmount,
    };
  }

  /// Returns the subtotal of items that qualify under this coupon's restrictions.
  double qualifyingSubtotal(List<CartItemModel> items) {
    final unrestricted = applicableShopId == null &&
        applicableProductIds.isEmpty &&
        applicableCategoryIds.isEmpty;
    if (unrestricted) {
      return items.fold(0.0, (s, i) => s + i.price * i.quantity);
    }
    return items
        .where((i) =>
            (applicableShopId == null || i.shopUserId == applicableShopId) &&
            (applicableProductIds.isEmpty || applicableProductIds.contains(i.productId)) &&
            (applicableCategoryIds.isEmpty ||
                (i.categoryId != null && applicableCategoryIds.contains(i.categoryId))))
        .fold(0.0, (s, i) => s + i.price * i.quantity);
  }

  double calculateDiscount(double qualifyingAmount) {
    if (qualifyingAmount < minOrderAmount) return 0;
    if (discountType == 'percentage') {
      final raw = qualifyingAmount * discountValue / 100;
      return maxDiscountAmount != null ? raw.clamp(0.0, maxDiscountAmount!) : raw;
    }
    return discountValue > qualifyingAmount ? qualifyingAmount : discountValue;
  }

  @override
  bool operator ==(Object other) => other is CouponModel && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

