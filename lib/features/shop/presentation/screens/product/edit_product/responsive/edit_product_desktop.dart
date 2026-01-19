import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/controllers/product/product_images_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/widgets/additional_images.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/widgets/bottom_navigation.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/widgets/product_attributes.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/widgets/product_brand.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/widgets/product_categories.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/widgets/product_stock_pricing.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/widgets/product_thumbnail.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/widgets/product_type.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/widgets/title_description.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/widgets/variations.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/widgets/visibility.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProductDesktopScreen extends StatelessWidget {
  const EditProductDesktopScreen({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductImagesController());
    return Scaffold(
        bottomNavigationBar: ProductBottomNavigationButtons(product: product),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
            child: Column(
              children: [
                EasyRBreadcrumbsWithHeader(
                    heading: AppLocalizations.of(context)!.nProducts('edit'),
                    breadcrumbItems: [
                      BaseRoutes.products,
                      AppLocalizations.of(context)!.nProducts('edit')
                    ]),
                const SizedBox(
                  height: EasyRSizes.spaceBtwSections,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: EasyRDeviceUtils.isTabletScreen(context) ? 2 : 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const ProductTitleAndDescription(),
                          const SizedBox(height: EasyRSizes.spaceBtwSections),
                          EasyRoundedContainer(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLocalizations.of(context)!
                                      .nProducts('stockPricing'),
                                  style:
                                      Theme.of(context).textTheme.headlineSmall,
                                ),
                                const SizedBox(
                                  height: EasyRSizes.spaceBtwItems,
                                ),

                                const ProductTypeWidget(),
                                const SizedBox(
                                    height: EasyRSizes.spaceBtwInputFields),

                                //stock
                                const ProductStockAndPricing(),
                                const SizedBox(
                                    height: EasyRSizes.spaceBtwSections),

                                //Attributes
                                const ProductAttributes(),
                                const SizedBox(
                                    height: EasyRSizes.spaceBtwSections),
                              ],
                            ),
                          ),
                          const SizedBox(height: EasyRSizes.spaceBtwSections),
                          const ProductVariations(),
                        ],
                      ),
                    ),
                    const SizedBox(width: EasyRSizes.defaultSpace),
                    Expanded(
                        child: Column(
                      children: [
                        const ProductThumbnailImage(),
                        const SizedBox(height: EasyRSizes.spaceBtwSections),

                        EasyRoundedContainer(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  AppLocalizations.of(context)!
                                      .nProducts('allImages'),
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall),
                              const SizedBox(width: EasyRSizes.spaceBtwItems),
                              ProductAdditionalImages(
                                additionalProductImageUrls:
                                    controller.additionalProductImageUrls,
                                onTapToAddImages: () =>
                                    controller.selectMultipleProductImages(),
                                onTapToRemoveImage: (index) =>
                                    controller.removeImage(index),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: EasyRSizes.spaceBtwSections),

                        const ProductBrand(),
                        const SizedBox(height: EasyRSizes.spaceBtwSections),

                        //Product Categories
                        ProductCategories(product: product),
                        const SizedBox(height: EasyRSizes.spaceBtwSections),

                        //Product Visibility
                        const ProductVisibilityWidget(),
                        const SizedBox(height: EasyRSizes.spaceBtwSections),
                      ],
                    )),
                  ],
                )
              ],
            ),
          ),
        ));
  }
}
