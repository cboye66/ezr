import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/texts/section_heading.dart';
import 'package:easyriz/data/repositories/coupon/coupon_repository.dart';
import 'package:easyriz/features/shop/models/coupon_model.dart';
import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:easyriz/features/shop/models/payment_method/payment_method_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CheckoutController extends GetxController {
  static CheckoutController get instance => sl();

  final Rx<PaymentMethodModel> selectedPaymentMethod = PaymentMethodModel.empty().obs;

  final _couponRepo = Get.put(CouponRepository());
  final couponTextController = TextEditingController();
  Rx<CouponModel?> appliedCoupon = Rx<CouponModel?>(null);
  RxString couponError = ''.obs;
  RxBool couponLoading = false.obs;
  RxDouble discountAmount = 0.0.obs;

  @override
  void onClose() {
    couponTextController.dispose();
    super.onClose();
  }

  Future<void> applyCoupon(double subTotal, List<CartItemModel> items) async {
    final code = couponTextController.text.trim();
    if (code.isEmpty) return;
    couponError.value = '';
    couponLoading.value = true;
    try {
      final coupon = await _couponRepo.fetchCoupon(code);
      if (coupon == null) {
        couponError.value = 'Invalid or expired coupon code.';
        appliedCoupon.value = null;
        discountAmount.value = 0;
        return;
      }
      if (coupon.expiresAt != null && coupon.expiresAt!.isBefore(DateTime.now())) {
        couponError.value = 'This coupon has expired.';
        appliedCoupon.value = null;
        discountAmount.value = 0;
        return;
      }
      if (coupon.maxUses != null && coupon.useCount >= coupon.maxUses!) {
        couponError.value = 'This coupon has reached its usage limit.';
        appliedCoupon.value = null;
        discountAmount.value = 0;
        return;
      }
      if (coupon.maxUsesPerUser != null) {
        final userId = sl<SupabaseClient>().auth.currentUser?.id ?? '';
        if (userId.isNotEmpty) {
          final userCount = await _couponRepo.getUserRedemptionCount(coupon.id, userId);
          if (userCount >= coupon.maxUsesPerUser!) {
            couponError.value = 'You have already used this coupon.';
            appliedCoupon.value = null;
            discountAmount.value = 0;
            return;
          }
        }
      }
      final qualifying = coupon.qualifyingSubtotal(items);
      if (qualifying == 0) {
        couponError.value = 'This coupon does not apply to items in your cart.';
        appliedCoupon.value = null;
        discountAmount.value = 0;
        return;
      }
      if (qualifying < coupon.minOrderAmount) {
        couponError.value = 'Minimum qualifying order of ${coupon.minOrderAmount.toStringAsFixed(0)} required.';
        appliedCoupon.value = null;
        discountAmount.value = 0;
        return;
      }
      appliedCoupon.value = coupon;
      discountAmount.value = coupon.calculateDiscount(qualifying);
    } catch (_) {
      couponError.value = 'Could not validate coupon. Try again.';
    } finally {
      couponLoading.value = false;
    }
  }

  void removeCoupon() {
    appliedCoupon.value = null;
    discountAmount.value = 0;
    couponError.value = '';
    couponTextController.clear();
  }

  @override
  void onInit() {
    selectedPaymentMethod.value = PaymentMethodModel(name: 'Cash-on-Delivery', image: EasyRImages.defaultImage);

    super.onInit();
  }

  Future<dynamic> selectPaymentMethod(BuildContext context) {

    return showModalBottomSheet(
      context: context, 
      builder: (_) => SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(EasyRSizes.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EasyRSectionHeading(title: 'Select Payment Method'),
              const SizedBox(height: EasyRSizes.spaceBtwSections,),
              EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'Cash-On-Delivey', image: EasyRImages.cashXaf),),
              const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'MTN MoMo', image: EasyRImages.mtnMomo),),
              const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'Orange MoMo', image: EasyRImages.orangeMo),),
              const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              // EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'PayPal', image: EasyRImages.paypal),),
              // const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              // EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'MasterCard', image: EasyRImages.masterCard),),
              // const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              // EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'VISA', image: EasyRImages.visa),),
              // const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              // EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'Apple Pay', image: EasyRImages.applePay),),
              // const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              // EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'Google Pay', image: EasyRImages.googlePay),),
              // const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              const SizedBox(height: EasyRSizes.spaceBtwSections,),
            ],
          )
        )
      )
    );
  }
}

class EasyRPaymentTile extends StatelessWidget {
  const EasyRPaymentTile({super.key, required this.paymentMethod});

  final PaymentMethodModel paymentMethod;
  @override
  Widget build(BuildContext context) {
    final controller = CheckoutController.instance;
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      onTap: () {
        controller.selectedPaymentMethod.value = paymentMethod;
        Get.back();
      },
      leading: EasyRoundedContainer(
        width: 40,
        height: 40,
        backgroundColor: EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.light : EasyRColors.white,
        padding: const EdgeInsets.all(EasyRSizes.sm),
        child: Image(image: AssetImage(paymentMethod.image), fit: BoxFit.contain)
      ),
      title: Text(paymentMethod.name),
      trailing: const Icon(Iconsax.arrow_right_34),
    );
  }
}