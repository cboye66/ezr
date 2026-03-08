import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:easyriz/utils/helpers/pricing_calculator.dart';
import 'package:flutter/material.dart';

import '../../../../../../../l10n/app_localizations.dart';

class OrderItems extends StatelessWidget {
  const OrderItems({super.key, required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final subTotal = order.items.fold<double>(0.00,
        (previousValue, item) => previousValue + (item.price * item.quantity));
    const discount = 0;
    return EasyRoundedContainer(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(AppLocalizations.of(context)!.nOrders('items'),
              style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: order.items.length,
            separatorBuilder: (context, index) => const SizedBox(),
            itemBuilder: (context, index) {
              final item = order.items[index];
              return Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        EasyRoundedImage(
                          backgroundColor: EasyRColors.primaryBackground,
                          imageType: item.image != null
                              ? ImageType.network
                              : ImageType.asset,
                          image: item.image ?? EasyRImages.defaultImage,
                        ),
                        const SizedBox(
                          width: EasyRSizes.spaceBtwItems,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium!
                                    .apply(color: EasyRColors.primary),
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (item.selectedVariation != null)
                                Text(
                                    item.selectedVariation!.entries
                                        .map((e) => '${e.key}: ${e.value}')
                                        .join(', '),
                                    style:
                                        Theme.of(context).textTheme.bodyMedium),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: EasyRSizes.spaceBtwItems,
                  ),
                  SizedBox(
                    width: EasyRDeviceUtils.isMobileScreen(context)
                        ? EasyRSizes.xl * 1.2
                        : EasyRSizes.xl * 2,
                    child: Text(
                      'x ${item.price.toStringAsFixed(0)}',
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(
                    width: EasyRSizes.spaceBtwItems,
                  ),
                  SizedBox(
                    width: EasyRDeviceUtils.isMobileScreen(context)
                        ? EasyRSizes.xl * 1.2
                        : EasyRSizes.xl * 2,
                    child: Text(
                      '${item.quantity}',
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.end,
                    ),
                  ),
                  const SizedBox(
                    width: EasyRSizes.spaceBtwItems,
                  ),
                  SizedBox(
                    width: EasyRDeviceUtils.isMobileScreen(context)
                        ? EasyRSizes.xl * 1.2
                        : EasyRSizes.xl * 2,
                    child: Text(
                      (item.price * item.quantity).toStringAsFixed(0),
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
                // contentPadding: EdgeInsets.zero,
                // title: Text(item.name, style: Theme.of(context).textTheme.bodyLarge),
                // subtitle: Text('Quantity: ${item.quantity}'),
                // trailing: Text('FCFA ${(item.price * item.quantity).toStringAsFixed(0)}', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
              );
            },
          ),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          EasyRoundedContainer(
            backgroundColor: EasyRColors.primary.withValues(alpha: 0.05),
            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Subtotal',
                        style: Theme.of(context).textTheme.titleLarge),
                    Text('FCFA ${subTotal.toStringAsFixed(0)}',
                        style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
                const SizedBox(
                  height: EasyRSizes.spaceBtwItems,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Discount',
                        style: Theme.of(context).textTheme.titleLarge),
                    Text('FCFA ${discount.toStringAsFixed(0)}',
                        style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
                const SizedBox(
                  height: EasyRSizes.spaceBtwItems,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Shipping',
                        style: Theme.of(context).textTheme.titleLarge),
                    Text('FCFA ${order.shippingCost.toStringAsFixed(0)}',
                        style: Theme.of(context).textTheme.titleLarge),
                    // Text('FCFA ${EasyRPricingCalculator.calculateShippingCost(subTotal, '')}', style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
                const SizedBox(
                  height: EasyRSizes.spaceBtwItems,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total',
                        style: Theme.of(context).textTheme.headlineSmall),
                    Text(
                        'FCFA ${EasyRPricingCalculator.calculateTotalPrice(subTotal - discount, '').toStringAsFixed(0)}',
                        style: Theme.of(context).textTheme.headlineSmall),
                  ],
                ),
              ],
            ),
          )
        ]));
  }
}
