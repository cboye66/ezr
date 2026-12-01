import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:easyriz/utils/helpers/pricing_calculator.dart';
import 'package:flutter/material.dart';

import '../../../../../../../l10n/app_localizations.dart';

class OrderItems extends StatelessWidget {
  const OrderItems({super.key, required this.order, this.groupByShop = false});

  final OrderModel order;
  /// When true, items are grouped by businessName with a per-shop status chip.
  final bool groupByShop;

  @override
  Widget build(BuildContext context) {
    if (groupByShop && order.items.any((i) => i.businessName != null && i.businessName!.isNotEmpty)) {
      return _GroupedItems(order: order);
    }
    return _FlatItems(order: order);
  }
}

/// Flat list (admin view or single-shop orders)
class _FlatItems extends StatelessWidget {
  const _FlatItems({required this.order});
  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final subTotal = order.items.fold<double>(0.0, (s, i) => s + i.price * i.quantity);
    const discount = 0;
    return EasyRoundedContainer(
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(AppLocalizations.of(context)!.nOrders('items'),
            style: Theme.of(context).textTheme.headlineMedium),
        _ItemList(items: order.items, currency: order.currency),
        const SizedBox(height: EasyRSizes.spaceBtwSections),
        _Totals(order: order, subTotal: subTotal, discount: discount.toDouble()),
      ]),
    );
  }
}

/// Grouped by shop (shopper view)
class _GroupedItems extends StatelessWidget {
  const _GroupedItems({required this.order});
  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    // Build group map preserving insertion order
    final Map<String, List<CartItemModel>> groups = {};
    for (final item in order.items) {
      final key = item.businessName?.trim().isNotEmpty == true ? item.businessName! : 'Other';
      groups.putIfAbsent(key, () => []).add(item);
    }

    final subTotal = order.items.fold<double>(0.0, (s, i) => s + i.price * i.quantity);
    const discount = 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...groups.entries.map((entry) {
          final shopName = entry.key;
          final shopStatus = order.shopStatuses[shopName];
          return Padding(
            padding: const EdgeInsets.only(bottom: EasyRSizes.spaceBtwItems),
            child: EasyRoundedContainer(
              padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(shopName,
                            style: Theme.of(context).textTheme.headlineMedium,
                            overflow: TextOverflow.ellipsis),
                      ),
                      if (shopStatus != null) _StatusChip(status: shopStatus),
                    ],
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  _ItemList(items: entry.value, currency: order.currency),
                ],
              ),
            ),
          );
        }),
        EasyRoundedContainer(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: _Totals(order: order, subTotal: subTotal, discount: discount.toDouble()),
        ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});
  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final color = EasyRHelperFunctions.getOrderStatusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: EasyRSizes.sm, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusMd),
      ),
      child: Text(
        status.name[0].toUpperCase() + status.name.substring(1),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _ItemList extends StatelessWidget {
  const _ItemList({required this.items, required this.currency});
  final List<CartItemModel> items;
  final String currency;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(),
      itemBuilder: (context, index) {
        final item = items[index];
        return Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  EasyRoundedImage(
                    backgroundColor: EasyRColors.primaryBackground,
                    imageType: item.image != null ? ImageType.network : ImageType.asset,
                    image: item.image ?? EasyRImages.defaultImage,
                    width: 60,
                    height: 60,
                    padding: EasyRSizes.xs / 2,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(width: EasyRSizes.spaceBtwItems),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title,
                            style: Theme.of(context).textTheme.titleMedium!.apply(color: EasyRColors.primary),
                            overflow: TextOverflow.ellipsis),
                        if (item.selectedVariation != null)
                          Text(
                              item.selectedVariation!.entries.map((e) => '${e.key}: ${e.value}').join(', '),
                              style: Theme.of(context).textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: EasyRSizes.spaceBtwItems),
            SizedBox(
              width: EasyRDeviceUtils.isMobileScreen(context) ? EasyRSizes.xl * 1.2 : EasyRSizes.xl * 2,
              child: Text('x ${item.price.toStringAsFixed(0)}',
                  style: Theme.of(context).textTheme.bodyLarge, textAlign: TextAlign.center),
            ),
            const SizedBox(width: EasyRSizes.spaceBtwItems),
            SizedBox(
              width: EasyRDeviceUtils.isMobileScreen(context) ? EasyRSizes.xl * 1.2 : EasyRSizes.xl * 2,
              child: Text('${item.quantity}',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.end),
            ),
            const SizedBox(width: EasyRSizes.spaceBtwItems),
            SizedBox(
              width: EasyRDeviceUtils.isMobileScreen(context) ? EasyRSizes.xl * 1.2 : EasyRSizes.xl * 2,
              child: Text((item.price * item.quantity).toStringAsFixed(0),
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.end),
            ),
          ],
        );
      },
    );
  }
}

class _Totals extends StatelessWidget {
  const _Totals({required this.order, required this.subTotal, required this.discount});
  final OrderModel order;
  final double subTotal;
  final double discount;

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      backgroundColor: EasyRColors.primary.withValues(alpha: 0.05),
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _row(context, 'Subtotal', '${order.currency} ${subTotal.toStringAsFixed(0)}'),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          _row(context, 'Discount', '${order.currency} ${discount.toStringAsFixed(0)}'),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          _row(context, 'Shipping', '${order.currency} ${order.shippingCost.toStringAsFixed(0)}'),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total', style: Theme.of(context).textTheme.headlineSmall),
              Text(
                '${order.currency} ${EasyRPricingCalculator.calculateTotalPrice(subTotal - discount, '').toStringAsFixed(0)}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.titleLarge),
        Text(value, style: Theme.of(context).textTheme.titleLarge),
      ],
    );
  }
}
