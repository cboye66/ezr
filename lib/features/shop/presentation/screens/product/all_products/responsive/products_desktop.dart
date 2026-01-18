import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/common/widgets/loaders/animation_loader.dart';
import 'package:easyriz/features/shop/controllers/product/product_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/product/all_products/table/product_table.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductsDesktopScreen extends StatelessWidget {
  const ProductsDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductController());
    return Scaffold(
        body: SingleChildScrollView(
            child: Padding(
                padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EasyRBreadcrumbsWithHeader(
                        heading: AppLocalizations.of(context)!
                            .nSideBarItems('products'),
                        breadcrumbItems: [
                          AppLocalizations.of(context)!
                              .nSideBarItems('products')
                        ]),
                    const SizedBox(height: EasyRSizes.spaceBtwSections),
                    EasyRoundedContainer(
                        child: Column(
                      children: [
                        EasyRTableHeader(
                          buttonText:
                              AppLocalizations.of(context)!.nProducts('new'),
                          onPressed: () =>
                              Get.toNamed(BaseRoutes.createProduct),
                          searchTextController: controller.searchTextController,
                          searchOnChanged: (query) =>
                              controller.searchQuery(query),
                        ),
                        const SizedBox(height: EasyRSizes.spaceBtwItems),
                        Obx(() {
                          if (controller.isLoading.value)
                            return EasyRAnimationLoaderWidget(
                                animation: EasyRImages.loadingJuggleAnimation,
                                text: AppLocalizations.of(context)!
                                    .nProducts('0'),
                                height: 200,
                                width: 200); //const EasyRLoaderAnimation();
                          return const ProductTable();
                        }),
                      ],
                    ))
                  ],
                ))));
  }
}
