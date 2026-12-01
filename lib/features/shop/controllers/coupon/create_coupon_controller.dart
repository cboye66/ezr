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
import 'package:supabase_flutter/supabase_flutter.dart';

class CreateCouponController extends GetxController {
  static CreateCouponController get instance => Get.find();

  final formKey = GlobalKey<FormState>();
  final _repo = Get.put(CouponRepository());

  final code = TextEditingController();
  final discountValue = TextEditingController();
  final minOrderAmount = TextEditingController();
  final maxUses = TextEditingController();
  final maxUsesPerUser = TextEditingController();
  final maxDiscountAmount = TextEditingController();
  final applicableShopId = TextEditingController();
  final applicableProductIds = TextEditingController(); // comma-separated
  final applicableCategoryIds = TextEditingController(); // comma-separated

  RxString discountType = 'percentage'.obs;
  RxBool isActive = true.obs;
  Rx<DateTime?> expiresAt = Rx<DateTime?>(null);

  bool get isAdmin =>
      UserRole.fromString(SettingsController.instance.settings.value.userRole) == UserRole.admin;

  List<String> _parseIds(String raw) =>
      raw.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();

  Future<void> createCoupon() async {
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
      if (await _repo.codeExists(codeUpper)) {
        EasyRFullScreenLoader.stopLoading();
        EasyRLoaders.errorSnackBar(title: 'Duplicate code', message: 'A coupon with this code already exists.');
        return;
      }

      final userId = sl<SupabaseClient>().auth.currentUser?.id ?? '';
      final shopId = isAdmin ? (applicableShopId.text.trim().isEmpty ? null : applicableShopId.text.trim()) : userId;

      final coupon = CouponModel(
        id: '',
        code: codeUpper,
        discountType: discountType.value,
        discountValue: double.tryParse(discountValue.text.trim()) ?? 0,
        minOrderAmount: double.tryParse(minOrderAmount.text.trim()) ?? 0,
        maxUses: maxUses.text.trim().isEmpty ? null : int.tryParse(maxUses.text.trim()),
        maxUsesPerUser: maxUsesPerUser.text.trim().isEmpty ? null : int.tryParse(maxUsesPerUser.text.trim()),
        maxDiscountAmount: maxDiscountAmount.text.trim().isEmpty ? null : double.tryParse(maxDiscountAmount.text.trim()),
        expiresAt: expiresAt.value,
        isActive: isActive.value,
        createdBy: userId,
        applicableShopId: shopId,
        applicableProductIds: _parseIds(applicableProductIds.text),
        applicableCategoryIds: _parseIds(applicableCategoryIds.text),
      );

      final saved = await _repo.createCoupon(coupon);
      // Update list controller only if it's already registered (user may have
      // navigated directly to create-coupon without opening the list first).
      if (Get.isRegistered<CouponController>()) {
        CouponController.instance.addItemToLists(saved);
      }
      resetFields();
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.successSnackBar(title: 'Coupon created', message: '${saved.code} is ready to use.');
      Get.toNamed(BaseRoutes.coupons);
    } catch (e) {
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(title: 'Error', message: e.toString());
    }
  }

  void resetFields() {
    code.clear();
    discountValue.clear();
    minOrderAmount.clear();
    maxUses.clear();
    maxUsesPerUser.clear();
    maxDiscountAmount.clear();
    applicableShopId.clear();
    applicableProductIds.clear();
    applicableCategoryIds.clear();
    discountType.value = 'percentage';
    isActive.value = true;
    expiresAt.value = null;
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
