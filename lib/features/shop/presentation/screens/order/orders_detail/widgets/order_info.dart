import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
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
    final settings = SettingsController.instance.settings.value;
    final role = UserRole.fromString(settings.userRole);
    final isAdmin = role == UserRole.admin;
    final businessName = settings.businessName.trim();

    // For retailer: use their shop's status from shopStatuses (fall back to global)
    final effectiveStatus = isAdmin
        ? order.status
        : order.shopStatuses[businessName] ?? order.status;

    controller.orderStatus.value = effectiveStatus;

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
            const SizedBox(height: EasyRSizes.spaceBtwSections),
            Row(
              children: [
                Expanded(
                    flex: 2,
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    kIsWeb
                        ? Text(AppLocalizations.of(context)!.nOrders('orderDate'))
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
                      children: [
                        Obx(() {
                          if (controller.statusLoader.value) return const EasyRShimmerEffect(width: double.infinity, height: 55);

                          if (!orderStatusChangeable) {
                            return EasyRoundedContainer(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: EasyRSizes.sm, vertical: 0),
                              backgroundColor: kIsWeb ? EasyRHelperFunctions.getOrderStatusColor(effectiveStatus).withValues(alpha: 0.1) : Colors.transparent,
                              child: Text(
                                effectiveStatus.name.capitalizeFirst!,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                        color: EasyRHelperFunctions.getOrderStatusColor(effectiveStatus),
                                        fontWeight: FontWeight.bold),
                              ),
                            );
                          }

                          return EasyRoundedContainer(
                            padding: const EdgeInsets.symmetric(
                                horizontal: EasyRSizes.sm, vertical: 0),
                            child: DropdownButton<OrderStatus>(
                              items: OrderStatus.values.map((status) {
                                return DropdownMenuItem(
                                  value: status,
                                  child: Text(
                                    status.name.capitalizeFirst!,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.copyWith(
                                            color: EasyRHelperFunctions.getOrderStatusColor(status),
                                            fontWeight: FontWeight.bold),
                                  ),
                                );
                              }).toList(),
                              value: controller.orderStatus.value,
                              onChanged: (OrderStatus? newStatus) {
                                if (newStatus != null) {
                                  controller.orderStatus.value = newStatus;
                                  OrderController.instance.updateOrderStatus(order, newStatus);
                                }
                              },
                            ),
                          );
                        })
                      ],
                    )),
              ],
            ),
            const SizedBox(height: EasyRSizes.spaceBtwItems),
            Text('${AppLocalizations.of(context)!.nOrders('orderTotal')} \n ${order.currency} ${order.totalAmount.toStringAsFixed(0)}',
                        style: Theme.of(context).textTheme.bodyLarge),
          ],
        ));
  }
}
