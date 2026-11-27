import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/common/widgets/products/card/product_card_vertical.dart';
import 'package:easyriz/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/frontshop/controllers/category_controller.dart';
import 'package:easyriz/features/frontshop/screens/all_products/all_products.dart';
import 'package:easyriz/features/frontshop/screens/store/widgets/category_brands.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EasyRCategoryTab extends StatelessWidget {
  const EasyRCategoryTab({
    super.key, required this.category,
  });

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final controller = FrontCategoryController.instance;
    final l = AppLocalizations.of(context)!;

    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              CategoryBrands(category: category),
              const SizedBox(height: EasyRSizes.spaceBtwItems),

              FutureBuilder(
                future: controller.getCategoryProducts(categoryId: category.id!),
                builder: (context, asyncSnapshot) {
                  final widget = EasyRCloudHelperFunctions.checkMultiRecordState(
                    snapshot: asyncSnapshot,
                    loader: const EasyRVerticalProductShimmer(),
                    nothingFound: Padding(
                      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                      child: Text(
                        AppLocalizations.of(context)!.noCurrencyProductsIn(
                          category.name,
                          ProfilesController.instance.preferredCurrency.value,
                        ),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  );
                  if (widget != null) return widget;

                  final products = asyncSnapshot.data!;
                  return Column(
                    children: [
                      EasyRAreaSectionHeading(
                        title: l.nFrontshop('youMightLike'),
                        onPressed: () => Get.to(AllProductsScreen(
                          title: category.name,
                          futureMethod: controller.getCategoryProducts(categoryId: category.id!, limit: -1),
                        )),
                      ),
                      const SizedBox(height: EasyRSizes.spaceBtwItems),
                      EasyRGridLayout(
                        itemCount: products.length,
                        itemBuilder: (_, index) => EasyRProductCardVertical(product: products[index]),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
            ],
          ),
        ),
      ],
    );
  }
}