import 'package:easyriz/data/repositories/coupon/coupon_repository.dart';
import 'package:easyriz/features/shop/controllers/coupon/coupon_controller.dart';
import 'package:easyriz/features/shop/models/coupon_model.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditCouponController extends GetxController {
  static EditCouponController get instance => Get.find();

  final formKey = GlobalKey<FormState>();
  final _repo = Get.put(CouponRepository());

  final code = TextEditingController();
  final discountValue = TextEditingController();
  final minOrderAmount = TextEditingController();
  final maxUses = TextEditingController();
  final maxUsesPerUser = TextEditingController();
  final maxDiscountAmount = TextEditingController();
  final applicableShopId = TextEditingController();
  final applicableProductIds = TextEditingController();
  final applicableCategoryIds = TextEditingController();

  RxString discountType = 'percentage'.obs;
  RxBool isActive = true.obs;
  Rx<DateTime?> expiresAt = Rx<DateTime?>(null);

  late CouponModel _original;

  bool get isAdmin =>
      UserRole.fromString(SettingsController.instance.settings.value.userRole) == UserRole.admin;

  void init(CouponModel coupon) {
    _original = coupon;
    code.text = coupon.code;
    discountValue.text = coupon.discountValue.toString();
    minOrderAmount.text = coupon.minOrderAmount > 0 ? coupon.minOrderAmount.toString() : '';
    maxUses.text = coupon.maxUses?.toString() ?? '';
    maxUsesPerUser.text = coupon.maxUsesPerUser?.toString() ?? '';
    maxDiscountAmount.text = coupon.maxDiscountAmount?.toString() ?? '';
    applicableShopId.text = coupon.applicableShopId ?? '';
    applicableProductIds.text = coupon.applicableProductIds.join(', ');
    applicableCategoryIds.text = coupon.applicableCategoryIds.join(', ');
    discountType.value = coupon.discountType;
    isActive.value = coupon.isActive;
    expiresAt.value = coupon.expiresAt;
  }

  List<String> _parseIds(String raw) =>
      raw.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();

  Future<void> updateCoupon() async {
    try {
      EasyRFullScreenLoader.popUpCircular();
      if (!await sl<NetworkManager>().isConnected()) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }
      if (!formKey.currentState!.validate()) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      final codeUpper = code.text.trim().toUpperCase();
      if (codeUpper != _original.code && await _repo.codeExists(codeUpper, excludeId: _original.id)) {
        EasyRFullScreenLoader.stopLoading();
        EasyRLoaders.errorSnackBar(title: 'Duplicate code', message: 'A coupon with this code already exists.');
        return;
      }

      final shopId = isAdmin
          ? (applicableShopId.text.trim().isEmpty ? null : applicableShopId.text.trim())
          : _original.applicableShopId;

      final data = {
        'code': codeUpper,
        'discount_type': discountType.value,
        'discount_value': double.tryParse(discountValue.text.trim()) ?? 0,
        'min_order_amount': double.tryParse(minOrderAmount.text.trim()) ?? 0,
        'max_uses': maxUses.text.trim().isEmpty ? null : int.tryParse(maxUses.text.trim()),
        'max_uses_per_user': maxUsesPerUser.text.trim().isEmpty ? null : int.tryParse(maxUsesPerUser.text.trim()),
        'max_discount_amount': maxDiscountAmount.text.trim().isEmpty ? null : double.tryParse(maxDiscountAmount.text.trim()),
        'expires_at': expiresAt.value?.toIso8601String(),
        'is_active': isActive.value,
        'applicable_shop_id': shopId,
        'applicable_product_ids': _parseIds(applicableProductIds.text).isEmpty ? null : _parseIds(applicableProductIds.text),
        'applicable_category_ids': _parseIds(applicableCategoryIds.text).isEmpty ? null : _parseIds(applicableCategoryIds.text),
      };

      await _repo.updateCoupon(_original.id, data);

      final updated = CouponModel(
        id: _original.id,
        code: codeUpper,
        discountType: discountType.value,
        discountValue: double.tryParse(discountValue.text.trim()) ?? 0,
        minOrderAmount: double.tryParse(minOrderAmount.text.trim()) ?? 0,
        maxUses: maxUses.text.trim().isEmpty ? null : int.tryParse(maxUses.text.trim()),
        maxUsesPerUser: maxUsesPerUser.text.trim().isEmpty ? null : int.tryParse(maxUsesPerUser.text.trim()),
        maxDiscountAmount: maxDiscountAmount.text.trim().isEmpty ? null : double.tryParse(maxDiscountAmount.text.trim()),
        expiresAt: expiresAt.value,
        isActive: isActive.value,
        createdBy: _original.createdBy,
        applicableShopId: shopId,
        applicableProductIds: _parseIds(applicableProductIds.text),
        applicableCategoryIds: _parseIds(applicableCategoryIds.text),
        useCount: _original.useCount,
      );

      if (Get.isRegistered<CouponController>()) {
        CouponController.instance.updateItemFromLists(updated);
      }
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.successSnackBar(title: 'Coupon updated', message: '${updated.code} has been updated.');
      Get.toNamed(BaseRoutes.coupons);
    } catch (e) {
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(title: 'Error', message: e.toString());
    }
  }

  @override
  void onClose() {
    code.dispose();
    discountValue.dispose();
    minOrderAmount.dispose();
    maxUses.dispose();
    maxUsesPerUser.dispose();
    maxDiscountAmount.dispose();
    applicableShopId.dispose();
    applicableProductIds.dispose();
    applicableCategoryIds.dispose();
    super.onClose();
  }
}
