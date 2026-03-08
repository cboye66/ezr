import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/layouts/botton_navigation_menu.dart';
import 'package:easyriz/common/widgets/loaders/animation_loader.dart';
import 'package:easyriz/features/frontshop/controllers/order_controller.dart';
import 'package:easyriz/features/frontshop/screens/order/order_details.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/sizes.dart';

class OrderListItems extends StatelessWidget {
  const OrderListItems({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FrontOrderController());
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return FutureBuilder(
      future: controller.fetchUserOrders(),
      builder: (_, snapshot) {
        final emptyWidget = EasyRAnimationLoaderWidget(
          text: 'No Orders Yet', 
          animation: EasyRImages.loadingJuggleAnimation,
          showAction: true,
          actionText: 'Let\'s go shopping',
          onActionPressed: () => Get.off(() => const BottomNavigationMenu()),
        );

        final response = EasyRCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot, nothingFound: emptyWidget);
        if(response != null) return response;

        final orders = snapshot.data!;

        return ListView.separated(
          shrinkWrap: true,
          itemCount: orders.length,
          separatorBuilder: (_, __) => const SizedBox(height: EasyRSizes.spaceBtwItems),
          itemBuilder: (_, index){
            final order = orders[index]; 
            return EasyRoundedContainer(
            padding: const EdgeInsets.all(EasyRSizes.md),
            showBorder: true,
            backgroundColor: dark ? Colors.grey.shade800 : Colors.grey.shade200,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Icon(Iconsax.ship),
                    const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.orderStatusText,
                            style: Theme.of(context).textTheme.bodyLarge!.apply(
                                color: EasyRColors.primary, fontWeightDelta: 1),
                          ),
                          Text(
                            order.formattedOrderDate,
                            style: Theme.of(context).textTheme.headlineSmall,
                          )
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Get.to(() => FrontOrderDetails(order: order)),  // Get.toNamed(BaseRoutes.orderDetails, arguments: order),
                      icon: const Icon(
                        Iconsax.arrow_right_34,
                        size: EasyRSizes.iconSm,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
          
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          const Icon(Iconsax.tag),
                          const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Order',
                                  style: Theme.of(context).textTheme.labelMedium,
                                ),
                                Text(
                                  order.docId,
                                  style: Theme.of(context).textTheme.headlineSmall,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          const Icon(Iconsax.calendar),
                          const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Delivery Date',
                                  style: Theme.of(context).textTheme.labelMedium,
                                ),
                                Text(
                                  order.formattedDeliveryDate,
                                  style: Theme.of(context).textTheme.headlineSmall,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
       });
      }
    );
  }
}
