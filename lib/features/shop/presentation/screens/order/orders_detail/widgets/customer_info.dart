import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/controllers/order/order_detail_controller.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../l10n/app_localizations.dart';

class CustomerInfo extends StatelessWidget {
  const CustomerInfo({super.key, required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrderDetailController());
    controller.order.value = order;
    // see video at 30:16s
    //controller.getCustomerOfCurrentOrder();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /*
        EasyRoundedContainer(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppLocalizations.of(context)!.nOrders('customer'),
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const EasyRoundedImage(
                      imageType: ImageType.asset,
                      image: EasyRImages.user
                      ),
                  const SizedBox(width: EasyRSizes.xs),
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(order.deliveryAddress!.name ?? '',
                              style: Theme.of(context).textTheme.titleLarge,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1),
                        ]),
                  )
                ],
              ),
              Text(order.deliveryAddress!.phoneNumber,
                  overflow: TextOverflow.ellipsis, maxLines: 1),
            ],
          ),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections * 0.7), 
        */
        SizedBox(
          width: double.infinity,
          child: EasyRoundedContainer(
            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Contact Details',
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: EasyRSizes.spaceBtwSections),
                Text(order.deliveryAddress!.name ?? '',
                              style: Theme.of(context).textTheme.titleLarge,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1),                
                const SizedBox(height: EasyRSizes.spaceBtwSections),
                Text('Email: <>',
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
                Text(order.deliveryAddress!.phoneNumber,
                    style: Theme.of(context).textTheme.titleSmall),
              ],
            ),
          ),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections * 0.7),
        SizedBox(
          width: double.infinity,
          child: EasyRoundedContainer(
            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Shipping Address',
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: EasyRSizes.spaceBtwSections),
                Text(order.deliveryAddress != null ? order.deliveryAddress!.street : '',
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
                Text(order.deliveryAddress != null ? "${order.deliveryAddress!.postalCode} ${order.deliveryAddress!.city} ${order.deliveryAddress!.state} ${order.deliveryAddress!.country}" : '',
                    style: Theme.of(context).textTheme.titleSmall),
              ],
            ),
          ),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections * 0.7),
        SizedBox(
          width: double.infinity,
          child: EasyRoundedContainer(
            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: 
                [
                  Text('Delivery Address',
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: EasyRSizes.spaceBtwSections),
                  if (order.billingAddressSameAsShipping)
                    Text(order.deliveryAddress != null ? order.deliveryAddress!.street : '',
                      style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  if (order.billingAddressSameAsShipping)
                    Text( order.deliveryAddress != null ? "${order.deliveryAddress!.postalCode} ${order.deliveryAddress!.city} ${order.deliveryAddress!.state} ${order.deliveryAddress!.country}" : '',
                      style: Theme.of(context).textTheme.titleSmall),

                  if (!order.billingAddressSameAsShipping)
                    Text(order.billingAddress != null ? order.billingAddress!.street : '',
                      style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  if (!order.billingAddressSameAsShipping)
                    Text( order.billingAddress != null ? "${order.billingAddress!.postalCode} ${order.billingAddress!.city} ${order.billingAddress!.state} ${order.billingAddress!.country}" : '',
                      style: Theme.of(context).textTheme.titleSmall),
                ],
            ),
          ),
        )
      ],
    );
  }
}
