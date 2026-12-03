import 'package:easyriz/common/widgets/containers/primary_header_container.dart';
import 'package:easyriz/common/widgets/containers/search_container.dart';
import 'package:easyriz/common/widgets/layouts/wide_screen_wrapper.dart';
import 'package:easyriz/common/widgets/products/card/product_card_vertical.dart';
import 'package:easyriz/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/frontshop/controllers/product_controller.dart';
import 'package:easyriz/features/frontshop/screens/all_products/all_products.dart';
import 'package:easyriz/features/frontshop/screens/home/widgets/home_appbar.dart';
import 'package:easyriz/features/frontshop/screens/home/widgets/home_categories.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/layouts/grid_layout.dart';
import 'widgets/promo_slider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FrontProductController());
    return Scaffold(
      body: EasyRWideScreenWrapper(
        maxWidth: 1400,
        child: Column(
        children: [
          EasyRPrimaryHeaderContainer(
            child: Column(
              children: [
                const EasyRHomeAppBar(),
                const SizedBox(height: EasyRSizes.spaceBtwSections / 2),
                EasyRSearchContainer(
                  text: AppLocalizations.of(context)!.searchProducts,
                  useFormField: true,
                  showBackground: true,
                  showBorder: false,
                  //padding: EdgeInsets.zero,
                  searchTextController: controller.searchTextController,
                  searchOnChanged: (value) => controller.searchQuery.value = value,
                ),
                const SizedBox(height: EasyRSizes.spaceBtwSections),
                Padding(
                  padding: const EdgeInsetsGeometry.only(
                      left: EasyRSizes.defaultSpace * 0.7),
                  child: Column(
                    children: [
                      EasyRAreaSectionHeading(
                          title: AppLocalizations.of(context)!.nFrontshop('popularCategories'),
                          textColor: EasyRColors.white,
                          showActionButton: false),
                      const SizedBox(height: EasyRSizes.spaceBtwItems),
                      const HomeCategories()
                    ],
                  ),
                ),
              ],
            )
          ),          
          Expanded(
            child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                  child: Obx(
                    () => Column(
                      children: [
                      controller.searchQuery.value.length > 2 ? const SizedBox.shrink() :const EasyRPromoSlider(),
                      controller.searchQuery.value.length > 2 ? const SizedBox.shrink() : const SizedBox(height: EasyRSizes.spaceBtwSections),
                      controller.searchQuery.value.length > 2 ? const SizedBox.shrink() : EasyRAreaSectionHeading(
                        title:AppLocalizations.of(context)!.nFrontshop('popularProducts'),
                        onPressed: () => Get.to(() => AllProductsScreen(
                            title: AppLocalizations.of(context)!.nFrontshop('popularProducts'),
                            query: 'popular',
                            futureMethod: controller.fetchAllFeaturedProducts(),
                          )
                        ),
                      ),
                      const SizedBox(height: EasyRSizes.spaceBtwItems),
                      Obx(() {
                        final isSearchMode = controller.searchQuery.value.length > 2;

                        if (isSearchMode) {
                          if (controller.isSearching.value) return const EasyRVerticalProductShimmer();
                          final results = controller.searchResults;
                          if (results.isEmpty) {
                            return Center(
                              child: Padding(
                                padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                                child: Text(
                                  AppLocalizations.of(context)!.noCurrencyProducts(
                                      ProfilesController.instance.preferredCurrency.value),
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ),
                            );
                          }
                          return EasyRGridLayout(
                            itemCount: results.length,
                            itemBuilder: (_, index) => EasyRProductCardVertical(product: results[index]),
                          );
                        }

                        if (controller.isLoading.value) return const EasyRVerticalProductShimmer();

                        if (controller.featuredProducts.isEmpty) {
                          return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                            child: Text(
                              AppLocalizations.of(context)!.noCurrencyProducts(ProfilesController.instance.preferredCurrency.value),
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        );
                        }

                        return EasyRGridLayout(
                            itemCount: controller.featuredProducts.length,
                            itemBuilder: (_, index) => EasyRProductCardVertical(
                                product: controller.featuredProducts[index]));
                      })
                    ]),
                  ),
                )),
          ),
        ],
      ),
    ), // EasyRWideScreenWrapper
    );
  }
}
