import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/common/widgets/layouts/wide_screen_wrapper.dart';
import 'package:easyriz/common/widgets/products/card/product_card_horizontal.dart';
import 'package:easyriz/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/frontshop/controllers/category_controller.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../all_products/all_products.dart';

class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final categoryController = FrontCategoryController.instance;
    final l = AppLocalizations.of(context)!;
    final currency = ProfilesController.instance.preferredCurrency.value;

    return Scaffold(
      appBar: EasyRAppBar(
        title: Text(category.name, style: Theme.of(context).textTheme.headlineLarge),
        showBackArrow: true,
      ),
      body: EasyRWideScreenWrapper(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
            child: Column(
              children: [
                EasyRoundedImage(
                  width: double.infinity,
                  height: 250,
                  applyImageRadius: true,
                  imageType: ImageType.network,
                  image: category.image,
                ),
                const SizedBox(height: EasyRSizes.spaceBtwSections),

                FutureBuilder(
                  future: categoryController.getSubCategories(category.id!),
                  builder: (context, asyncSnapshot) {
                    const loader = EasyRVerticalProductShimmer();
                    final widget = EasyRCloudHelperFunctions.checkMultiRecordState(snapshot: asyncSnapshot, loader: loader);
                    if (widget != null) return widget;

                    final subCategories = asyncSnapshot.data!;

                    return ListView.builder(
                      shrinkWrap: true,
                      itemCount: subCategories.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final subCategory = subCategories[index];
                        return FutureBuilder(
                          future: categoryController.getCategoryProducts(categoryId: subCategory.id!),
                          builder: (context, asyncSnapshot) {
                            if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                              return const EasyRVerticalProductShimmer();
                            }

                            final products = asyncSnapshot.data ?? [];

                            if (products.isEmpty) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: EasyRSizes.spaceBtwItems),
                                child: Text(
                                  l.noCurrencyProductsIn(subCategory.name, currency),
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              );
                            }

                            return Column(
                              children: [
                                EasyRAreaSectionHeading(
                                  title: subCategory.name,
                                  onPressed: () => Get.to(
                                    () => AllProductsScreen(
                                      title: subCategory.name,
                                      futureMethod: categoryController.getCategoryProducts(categoryId: subCategory.id!, limit: -1),
                                    ),
                                    transition: Transition.zoom,
                                    duration: const Duration(milliseconds: 300),
                                  ),
                                ),
                                const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
                                SizedBox(
                                  height: 120,
                                  child: ListView.separated(
                                    itemCount: products.length,
                                    scrollDirection: Axis.horizontal,
                                    separatorBuilder: (context, index) => const SizedBox(width: EasyRSizes.spaceBtwItems),
                                    itemBuilder: (context, index) => EasyRProductCardHorizontal(product: products[index]),
                                  ),
                                ),
                                const SizedBox(height: EasyRSizes.spaceBtwSections),
                              ],
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
