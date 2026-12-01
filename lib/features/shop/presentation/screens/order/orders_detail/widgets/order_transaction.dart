import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderTransaction extends StatelessWidget {
  const OrderTransaction({super.key, required this.order});

  final OrderModel order;
  
  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Transaction Details', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          Row(
            children: [
              Expanded(
                flex: EasyRDeviceUtils.isMobileScreen(context) ? 2 : 1,
                child: Row(
                  children: [
                    const EasyRoundedImage(imageType: ImageType.asset, image: EasyRImages.paypal),
                    Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Payment via ${order.paymentMethod!.capitalize}', style: Theme.of(context).textTheme.titleLarge),
                          Text('${order.paymentMethod?.capitalize} fee ${order.currency} 0.00', style: Theme.of(context).textTheme.labelMedium),
                        ]
                      ),
                    )
                  ],
                ),
              ),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Date', style: Theme.of(context).textTheme.labelMedium),
                    Text(order.formattedOrderDate, style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Amount', style: Theme.of(context).textTheme.labelMedium),
                    Text('${order.currency} ${order.totalAmount.toStringAsFixed(0)}', style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              ),
            ],
          ),

          // const SizedBox(height: EasyRSizes.spaceBtwItems,),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Text('Transaction ID', style: Theme.of(context).textTheme.titleLarge),
          //     Text(order.transactionId ?? 'N/A', style: Theme.of(context).textTheme.bodyLarge),
          //   ],
          // ),

          if (order.discountAmount > 0) ...[
            const SizedBox(height: EasyRSizes.spaceBtwItems),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Coupon${order.couponCode != null ? ' (${order.couponCode})' : ''}',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                Text(
                  '- ${order.currency} ${order.discountAmount.toStringAsFixed(0)}',
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.green),
                ),
              ],
            ),
          ],
        ]
      ),
    );
  }
}