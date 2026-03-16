import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/features/shop/controllers/order/order_controller.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../l10n/app_localizations.dart';

class OrderInfo extends StatelessWidget {
  const OrderInfo({super.key, required this.order, this.orderStatusChangeable = true});

  final OrderModel order;
  final bool orderStatusChangeable;
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrderController());
    controller.orderStatus.value = order.status;
    return EasyRoundedContainer(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.nOrders('1'),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(
              order.docId,
              style: Theme.of(context).textTheme.bodyMedium,
            ),            
            const SizedBox(
              height: EasyRSizes.spaceBtwSections,
            ),
            // Add more widgets here to display order information
            Row(
              children: [
                Expanded(
                    flex: 2,
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    kIsWeb
                        ? Text(
                            AppLocalizations.of(context)!.nOrders('orderDate'))
                        : const SizedBox.shrink(),
                    Text(order.formattedOrderDate,
                        style: Theme.of(context).textTheme.bodyLarge),
                  ],
                )),
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    kIsWeb
                        ? Text(AppLocalizations.of(context)!.nOrders('items'))
                        : const SizedBox.shrink(),
                    Text(
                        '${order.items.length} ${AppLocalizations.of(context)!.nOrders('items')}',
                        style: Theme.of(context).textTheme.bodyLarge),
                  ],
                )),
                Expanded(
                    flex: EasyRDeviceUtils.isTabletScreen(context) ? 3 : 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      //mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        //const Text('Status'),
                        Obx(() {
                          if (controller.statusLoader.value) return const EasyRShimmerEffect(width: double.infinity, height: 55);

                          if(!orderStatusChangeable) {
                            return EasyRoundedContainer(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: EasyRSizes.sm, vertical: 0),
                              backgroundColor: kIsWeb ? EasyRHelperFunctions.getOrderStatusColor(order.status).withValues(alpha: 0.1) : Colors.transparent,
                              child: Text(
                                order.status.name.capitalizeFirst!,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                        color: EasyRHelperFunctions
                                            .getOrderStatusColor(order.status),
                                        fontWeight: FontWeight.bold),
                              ),
                            );
                          }

                          return EasyRoundedContainer(
                            padding: const EdgeInsets.symmetric(
                                horizontal: EasyRSizes.sm, vertical: 0),
                            //backgroundColor: kIsWeb ? EasyRHelperFunctions.getOrderStatusColor(order.status).withValues(alpha: 0.1) : Colors.transparent,
                            child: DropdownButton<OrderStatus>(
                              //dropdownColor: Colors.transparent,
                              //hint: Text('Update order status', style: Theme.of(context).textTheme.bodySmall),
                              items: OrderStatus.values.map((status) {
                                return DropdownMenuItem(
                                  value: status,
                                  child: Text(
                                    status.name.capitalizeFirst!,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.copyWith(
                                            color: EasyRHelperFunctions
                                                .getOrderStatusColor(status),
                                            fontWeight: FontWeight.bold),
                                  ),
                                );
                              }).toList(),
                              value: order.status,
                              onChanged: (OrderStatus? newStatus) {
                                // Handle status change
                                OrderController.instance.updateOrderStatus(order, newStatus!);
                              },
                            ),
                          );
                        })
                      ],
                    )),
                // Expanded(
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Text(AppLocalizations.of(context)!.nOrders('orderTotal')),
                //       Text('FCFA ${order.totalAmount.toStringAsFixed(0)}',
                //         style: Theme.of(context).textTheme.bodyLarge),
                //     ],
                //   )
                // )
              ],
            ),
            const SizedBox(
              height: EasyRSizes.spaceBtwItems,
            ),
            Text('${AppLocalizations.of(context)!.nOrders('orderTotal')} \n FCFA ${order.totalAmount.toStringAsFixed(0)}',
                        style: Theme.of(context).textTheme.bodyLarge),
          ],
        ));
  }
}
