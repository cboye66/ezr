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
import 'package:get_storage/get_storage.dart';

class OrderInfo extends StatelessWidget {
  const OrderInfo({super.key, required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrderController());
    controller.orderStatus.value = order.status;
    return EasyRoundedContainer(
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Order Information', style: Theme.of(context).textTheme.headlineMedium,),
          const SizedBox(height: EasyRSizes.spaceBtwSections,),
          // Add more widgets here to display order information
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    kIsWeb ? const Text('Date') : const SizedBox.shrink(),
                    Text(order.formattedOrderDate, style: Theme.of(context).textTheme.bodyLarge),
                  ],
                )
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    kIsWeb ? const Text('Items') : const SizedBox.shrink(),
                    Text('${order.items.length} items', style: Theme.of(context).textTheme.bodyLarge),
                  ],
                )
              ),
              Expanded(
                flex: EasyRDeviceUtils.isTabletScreen(context) ? 3 : 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  //mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //const Text('Status'),
                    Obx(
                      () {
                        if(controller.statusLoader.value) return const EasyRShimmerEffect(width: double.infinity, height: 55);
                        
                        return EasyRoundedContainer(
                          padding: const EdgeInsets.symmetric(horizontal: EasyRSizes.sm, vertical: 0),
                          //backgroundColor: kIsWeb ? EasyRHelperFunctions.getOrderStatusColor(order.status).withValues(alpha: 0.1) : Colors.transparent,
                          child: DropdownButton<OrderStatus>(
                            //dropdownColor: Colors.transparent,
                            //hint: Text('Update order status', style: Theme.of(context).textTheme.bodySmall),
                            items: OrderStatus.values.map((status) {
                              return DropdownMenuItem(
                                
                                value: status,
                                child: Text(
                                  status.name.capitalizeFirst!,
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: EasyRHelperFunctions.getOrderStatusColor(status),
                                    fontWeight: FontWeight.bold
                                  ),
                                ),
                              );
                            }).toList(),
                            value: order.status,
                            onChanged: (OrderStatus? newStatus) {
                              // Handle status change
                              //OrderController.instance.updateOrderStatus(order, newStatus!);
                            },
                          ),
                        );
                      }
                    )
                  ],
                )
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Total'),
                    Text('\$${order.totalAmount.toStringAsFixed(2)}', style: Theme.of(context).textTheme.bodyLarge),
                  ],
                )
              )
            ],
          )
        ],
      )
    );
  }
}