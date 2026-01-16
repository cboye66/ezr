import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/common/widgets/loaders/animation_loader.dart';
import 'package:easyriz/common/widgets/loaders/loader_animation.dart';
import 'package:easyriz/features/shop/controllers/order/order_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/order/all_orders/table/data_table.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../l10n/app_localizations.dart';

class OrdersDesktopScreen extends StatelessWidget {
  const OrdersDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrderController());
    return Scaffold(
        body: SingleChildScrollView(
      child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EasyRBreadcrumbsWithHeader(
                  heading:
                      AppLocalizations.of(context)!.nSideBarItems('orders'),
                  breadcrumbItems: [
                    AppLocalizations.of(context)!.nSideBarItems('orders')
                  ]),
              const SizedBox(
                height: EasyRSizes.spaceBtwSections,
              ),
              EasyRoundedContainer(
                  child: Column(
                children: [
                  EasyRTableHeader(
                    showLeftWidget: false,
                    searchTextController: controller.searchTextController,
                    searchOnChanged: (query) => controller.searchQuery(query),
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  Obx(() {
                    if (controller.isLoading.value)
                      return EasyRAnimationLoaderWidget(
                          animation: EasyRImages.loadingJuggleAnimation,
                          text:  AppLocalizations.of(context)!.nOrders('0')
                          height: 200,
                          width: 200);
                    //const EasyRLoaderAnimation();
                    return const OrderTable();
                  }),
                ],
              ))
            ],
          )),
    ));
  }
}
