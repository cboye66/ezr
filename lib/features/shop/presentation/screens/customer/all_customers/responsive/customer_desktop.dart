import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/common/widgets/loaders/animation_loader.dart';
import 'package:easyriz/common/widgets/loaders/loader_animation.dart';
import 'package:easyriz/features/shop/controllers/user/user_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/all_customers/table/customer_table.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../l10n/app_localizations.dart';

class CustomerDesktopScreen extends StatelessWidget {
  const CustomerDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomerController());
    return Scaffold(
      body: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EasyRBreadcrumbsWithHeader(
                      heading: AppLocalizations.of(context)!
                          .nSideBarItems('customers'),
                      breadcrumbItems: [
                        AppLocalizations.of(context)!.nSideBarItems('customers')
                      ]),
                  const SizedBox(height: EasyRSizes.spaceBtwSections),
                  EasyRoundedContainer(
                      child: Column(
                    children: [
                      EasyRTableHeader(
                        showLeftWidget: false,
                        searchTextController: controller.searchTextController,
                        searchOnChanged: (query) =>
                            controller.searchQuery(query),
                      ),
                      SizedBox(
                        height: EasyRSizes.spaceBtwItems,
                      ),
                      Obx(() {
                        if (controller.isLoading.value)
                          return const EasyRLoaderAnimation();

                        return const CustomerTable();
                      })
                    ],
                  ))
                ],
              ))),
    );
  }
}
