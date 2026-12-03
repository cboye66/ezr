import 'package:easyriz/features/frontshop/controllers/review_controller.dart';
import 'package:easyriz/features/frontshop/screens/order/widgets/order_timeline.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/widgets/customer_info.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/widgets/order_info.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/widgets/order_items.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/widgets/order_transaction.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class FrontOrderDetails extends StatelessWidget {
  const FrontOrderDetails({super.key, required this.order});

  final OrderModel order;

  bool get _canReview =>
      order.status == OrderStatus.delivered ||
      order.status == OrderStatus.shipped;

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= EasyRSizes.desktopScreenSize;
    if (isDesktop) {
      return _DesktopOrderDetails(order: order, canReview: _canReview);
    }
    return _MobileOrderDetails(order: order, canReview: _canReview);
  }
}

class _MobileOrderDetails extends StatelessWidget {
  const _MobileOrderDetails({required this.order, required this.canReview});
  final OrderModel order;
  final bool canReview;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OrderInfo(order: order, orderStatusChangeable: false),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              EasyROrderTimeline(status: order.status),
              const SizedBox(height: EasyRSizes.spaceBtwSections * 0.7),
              OrderItems(order: order, groupByShop: true),
              const SizedBox(height: EasyRSizes.spaceBtwSections * 0.7),
              if (canReview) _ReviewItemsSection(order: order),
              OrderTransaction(order: order),
              const SizedBox(height: EasyRSizes.spaceBtwSections * 0.7),
              CustomerInfo(order: order),
              const SizedBox(height: EasyRSizes.spaceBtwSections * 0.7),
            ],
          ),
        ),
      ),
    );
  }
}

class _DesktopOrderDetails extends StatelessWidget {
  const _DesktopOrderDetails({required this.order, required this.canReview});
  final OrderModel order;
  final bool canReview;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  OrderInfo(order: order, orderStatusChangeable: false),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  EasyROrderTimeline(status: order.status),
                ],
              ),
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(
            flex: 6,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  OrderItems(order: order, groupByShop: true),
                  const SizedBox(height: EasyRSizes.spaceBtwSections * 0.7),
                  if (canReview) _ReviewItemsSection(order: order),
                  OrderTransaction(order: order),
                  const SizedBox(height: EasyRSizes.spaceBtwSections * 0.7),
                  CustomerInfo(order: order),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewItemsSection extends StatelessWidget {
  const _ReviewItemsSection({required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReviewController());
    final orderId = order.id ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppLocalizations.of(context)!.nFrontshop('rateYourPurchases'),
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: EasyRSizes.spaceBtwItems),
        ...order.items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: EasyRSizes.spaceBtwItems),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  item.title,
                  style: Theme.of(context).textTheme.bodyLarge,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems),
              OutlinedButton.icon(
                icon: const Icon(Iconsax.star, size: 16, color: EasyRColors.primary),
                label: const Text('Review'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  foregroundColor: EasyRColors.primary,
                  side: const BorderSide(color: EasyRColors.primary),
                  visualDensity: VisualDensity.compact,
                ),
                onPressed: () async {
                  final productId = item.productId;
                  final alreadyReviewed = await controller.hasReviewed(productId, orderId);
                  if (!context.mounted) return;
                  if (alreadyReviewed) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(AppLocalizations.of(context)!.nFrontshop('alreadyReviewed'))),
                    );
                    return;
                  }
                  controller.showReviewForm(context,
                      productId: productId, orderId: orderId);
                },
              ),
            ],
          ),
        )),
        const SizedBox(height: EasyRSizes.spaceBtwSections * 0.7),
      ],
    );
  }
}
