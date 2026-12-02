import 'package:easyriz/common/widgets/layouts/botton_navigation_menu.dart';
import 'package:easyriz/common/widgets/success_screen/success_screen.dart';
import 'package:easyriz/data/repositories/coupon/coupon_repository.dart';
import 'package:easyriz/data/repositories/order/order_repository.dart';
import 'package:easyriz/features/frontpersonalization/controllers/address_controller.dart';
import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/frontshop/controllers/checkout_controller.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class FrontOrderController extends GetxController {
  static FrontOrderController get instance => Get.find();

  final cartController = CartController.instance;
  final addressController = AddressController.instance;
  final checkoutController = CheckoutController.instance;
  final orderRepository = Get.put(OrderRepository());

  final SupabaseClient supabaseClient = sl();
  static const _uuid = Uuid();


  Future<List<OrderModel>> fetchUserOrders() async {
    try {
      final userOrders = await orderRepository.fetchUserOrders();
      return userOrders; 

    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
      return [];
    }
  }
  

  void processOrder(double totalAmount) async {
    try {
      EasyRFullScreenLoader.openLoadingDialog('Processing your order', EasyRImages.loadingJuggleAnimation);
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null || userId.isEmpty) {
        EasyRFullScreenLoader.stopLoading();
        EasyRLoaders.warningSnackBar(title: 'Session expired', message: 'Please sign in again to place your order.');
        return;
      }

      // Build per-shop maps from cart items for retailer notifications.
      final Map<String, OrderStatus> shopStatuses = {};
      final Map<String, String> shopUserIds = {};
      for (final item in cartController.cartItems) {
        final name = item.businessName ?? '';
        final uid = item.shopUserId ?? '';
        if (name.isNotEmpty) {
          shopStatuses[name] = OrderStatus.pending;
          if (uid.isNotEmpty) shopUserIds[name] = uid;
        }
      }

      // SECURITY TODO (#6): totalAmount and discountAmount are computed client-side.
      // A Supabase Edge Function or database trigger should recompute these on INSERT
      // using the coupon code and cart item prices to prevent manipulation.
      // SECURITY TODO (#13): Stock is not re-validated server-side at order time.
      // A trigger should decrement stock atomically and reject the order if insufficient.
      final order = OrderModel(
        userId: userId,
        docId: 'ER-${_uuid.v4()}',
        status: OrderStatus.pending,
        totalAmount: totalAmount,
        orderDate: DateTime.now(),
        paymentMethod: checkoutController.selectedPaymentMethod.value.name,
        deliveryAddress: addressController.selectedAddress.value,
        items: cartController.cartItems.toList(),
        billingAddressSameAsShipping: true,
        shippingCost: 0.0,
        taxCost: 0.0,
        currency: cartController.cartItems.isNotEmpty ? cartController.cartItems.first.currency : EasyRCurrencies.defaultCurrency,
        shopStatuses: shopStatuses,
        shopUserIds: shopUserIds,
        couponCode: checkoutController.appliedCoupon.value?.code,
        discountAmount: checkoutController.discountAmount.value,
      );
      await orderRepository.createOrder(order);

      // Record coupon redemption to enforce both global and per-user limits.
      final appliedCoupon = checkoutController.appliedCoupon.value;
      if (appliedCoupon != null) {
        final couponRepo = Get.put(CouponRepository());
        await couponRepo.recordRedemption(appliedCoupon.id, userId);
      }

      cartController.clearCart();
      checkoutController.removeCoupon();

      Get.off(
        () => SuccessScreen(
          title: AppLocalizations.of(Get.context!)!.nFrontshop('orderSuccess'),
          subtitle: 'Your order will be processed soon! \n \n The retailer will contact you to arrange payment and delivery \n \n Thank you for shopping with Easyriz. ',
          onPressed: () => Get.offAll(() => const BottomNavigationMenu()),
        )
      );

    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
    }    
  }
  
}