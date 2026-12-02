import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/features/shop/models/coupon_model.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/utils/constants/enums.dart';

class TestFixtures {
  static ProductModel simpleProduct({
    String id = 'prod-1',
    String title = 'Test Product',
    double price = 5000,
    double salePrice = 0,
    int stock = 10,
    String currency = 'FCFA',
    String userId = 'shop-user-1',
    String categoryId = 'cat-1',
  }) =>
      ProductModel(
        id: id,
        title: title,
        price: price,
        salePrice: salePrice,
        stock: stock,
        thumbnail: 'https://example.com/img.jpg',
        productType: ProductType.single.toString(),
        userId: userId,
        currency: currency,
        categoryId: categoryId,
        brand: BrandModel(id: 'brand-1', name: 'TestBrand', image: '', userId: userId, productsCount: 0, isFeatured: false),
        shop: SettingsModel(userId: userId, businessName: 'Test Shop'),
      );

  static CartItemModel cartItem({
    String productId = 'prod-1',
    String title = 'Test Product',
    double price = 5000,
    int quantity = 1,
    String currency = 'FCFA',
    String? shopUserId = 'shop-user-1',
    String? categoryId = 'cat-1',
    String? businessName = 'Test Shop',
  }) =>
      CartItemModel(
        productId: productId,
        title: title,
        price: price,
        quantity: quantity,
        currency: currency,
        shopUserId: shopUserId,
        categoryId: categoryId,
        businessName: businessName,
      );

  static CouponModel percentageCoupon({
    String id = 'coupon-1',
    String code = 'SAVE10',
    double discountValue = 10,
    double minOrderAmount = 0,
    int? maxUses,
    int useCount = 0,
    int? maxUsesPerUser,
    double? maxDiscountAmount,
    DateTime? expiresAt,
    String? applicableShopId,
    List<String> applicableProductIds = const [],
    List<String> applicableCategoryIds = const [],
  }) =>
      CouponModel(
        id: id,
        code: code,
        discountType: 'percentage',
        discountValue: discountValue,
        minOrderAmount: minOrderAmount,
        maxUses: maxUses,
        useCount: useCount,
        maxUsesPerUser: maxUsesPerUser,
        maxDiscountAmount: maxDiscountAmount,
        expiresAt: expiresAt,
        applicableShopId: applicableShopId,
        applicableProductIds: applicableProductIds,
        applicableCategoryIds: applicableCategoryIds,
      );

  static CouponModel fixedCoupon({
    String id = 'coupon-2',
    String code = 'FLAT500',
    double discountValue = 500,
    double minOrderAmount = 0,
  }) =>
      CouponModel(
        id: id,
        code: code,
        discountType: 'fixed',
        discountValue: discountValue,
        minOrderAmount: minOrderAmount,
      );
}
