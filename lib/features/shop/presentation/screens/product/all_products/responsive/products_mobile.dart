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
import 'package:iconsax/iconsax.dart';

class ProductsMobileScreen extends StatelessWidget {
  const ProductsMobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //return Scaffold(
    final controller = Get.put(ProductController());
    return Padding(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const EasyRBreadcrumbsWithHeader(heading: 'Products', breadcrumbItems: ['Products Screen']),
            const SizedBox(height: EasyRSizes.spaceBtwSections),

            // Low stock alert banner
            Obx(() {
              final count = controller.lowStockProducts.length;
              if (count == 0) return const SizedBox.shrink();
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: EasyRSizes.spaceBtwItems),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  border: Border.all(color: Colors.orange.shade300),
                  borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusMd),
                ),
                child: Row(
                  children: [
                    const Icon(Iconsax.warning_2, color: Colors.orange, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${AppLocalizations.of(context)!.nFrontshop('lowStock')}: $count '
                        '${count == 1 ? 'product' : 'products'} running low',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.orange.shade800),
                      ),
                    ),
                  ],
                ),
              );
            }),
              
            EasyRoundedContainer(
              child: Column(
                children: [
                  EasyRTableHeader(
                    buttonText: 'Add Products', 
                    onPressed: () => Get.toNamed(BaseRoutes.createProduct),
                    searchTextController: controller.searchTextController,
                    searchOnChanged: (query) => controller.searchQuery(query),                     
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  
                  Obx(() {
                      if(controller.isLoading.value) return EasyRAnimationLoaderWidget(animation: EasyRImages.loadingJuggleAnimation, text: 'No products found', height: 200, width: 200); //const EasyRLoaderAnimation();
                      return const ProductTable();
                    }
                  ),
                ],
              )
            ),
          ],
        )
      //)
    );
  }
}