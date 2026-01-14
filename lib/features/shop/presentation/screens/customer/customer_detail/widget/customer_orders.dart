import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/loaders/animation_loader.dart';
import 'package:easyriz/common/widgets/loaders/loader_animation.dart';
import 'package:easyriz/features/shop/controllers/user/user_detail_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/all_customers/table/customer_table.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/customer_detail/table/customer_order_table.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../../l10n/app_localizations.dart';

class CustomerOrders extends StatelessWidget {
  const CustomerOrders({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CustomerDetailController.instance;
    controller.getCustomerOrders();
    return EasyRoundedContainer(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Obx(() {
          if (controller.ordersLoading.value)
            return const EasyRLoaderAnimation();
          if (controller.allCustomerOrders.isEmpty) {
            return EasyRAnimationLoaderWidget(
                text: 'No Orders Found',
                animation: EasyRImages.loadingJuggleAnimation);
          }

          final totalAmount = controller.allCustomerOrders
              .fold(0.0, (prev, elt) => prev + elt.totalAmount);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppLocalizations.of(context)!.nSideBarItems('orders'),
                      style: Theme.of(context).textTheme.headlineMedium),
                  Text.rich(TextSpan(children: [
                    const TextSpan(text: 'Total Spent '),
                    TextSpan(
                        text: '\$${totalAmount.toStringAsFixed(2)}',
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .apply(color: EasyRColors.primary)),
                    TextSpan(
                        text:
                            ' on ${controller.allCustomerOrders.length} ${AppLocalizations.of(context)!.nSideBarItems('orders')}',
                        style: Theme.of(context).textTheme.bodyLarge),
                  ]))
                ],
              ),
              const SizedBox(
                height: EasyRSizes.spaceBtwItems,
              ),
              TextFormField(
                controller: controller.searchTextController,
                onChanged: (query) => controller.searchQuery(query),
                decoration: InputDecoration(
                    hintText:
                        '${AppLocalizations.of(context)!.searchHere} ${AppLocalizations.of(context)!.nSideBarItems('orders')}',
                    prefixIcon: const Icon(Iconsax.search_normal)),
              ),
              const SizedBox(
                height: EasyRSizes.spaceBtwItems,
              ),
              const CustomerOrderTable()
            ],
          );
        }));
  }
}
