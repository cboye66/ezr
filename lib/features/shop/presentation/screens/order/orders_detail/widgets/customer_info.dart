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
                      imageType: ImageType.asset, //see 31:16
                      image: EasyRImages.user //see 31:15
                      ),
                  const SizedBox(width: EasyRSizes.xs),
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Customer Noma',
                              style: Theme.of(context).textTheme.titleLarge,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1),
                          //const Text('customer.noma@easyriz.com', overflow: TextOverflow.ellipsis, maxLines: 1),
                        ]),
                  )
                ],
              ),
              const Text('customer.noma@easyriz.com',
                  overflow: TextOverflow.ellipsis, maxLines: 1),
            ],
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
                Text('Contact Details',
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: EasyRSizes.spaceBtwSections),
                Text('customer.noma@easyriz.com',
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
                Text('(+237) * **** ****',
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
                Text('EasyRiz Street 28',
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
                Text('02413 Molyko, Buea',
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
                Text('Billing Address',
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: EasyRSizes.spaceBtwSections),
                Text('EasyRiz Street 28',
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
                Text('02413 Molyko, Buea',
                    style: Theme.of(context).textTheme.titleSmall),
              ],
            ),
          ),
        )
      ],
    );
  }
}
