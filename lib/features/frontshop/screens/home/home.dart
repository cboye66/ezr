import 'package:easyriz/common/widgets/containers/primary_header_container.dart';
import 'package:easyriz/common/widgets/containers/search_container.dart';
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
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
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
      body: Column(
        children: [
          EasyRPrimaryHeaderContainer(
            child: Column(
              children: [
                const EasyRHomeAppBar(),
                const SizedBox(height: EasyRSizes.spaceBtwSections / 2),
                EasyRSearchContainer(
                  text: 'Search products ...',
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
                        if (controller.isLoading.value) return const EasyRVerticalProductShimmer();
                            
                        if (controller.featuredProducts.isEmpty) return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                            child: Text(
                              AppLocalizations.of(context)!.noCurrencyProducts(ProfilesController.instance.preferredCurrency.value),
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        );
                    
                        var productsSearch = controller.featuredProducts.toList();

                        if(controller.searchQuery.value.length > 2) {
                          return FutureBuilder(
                            future: controller.fetchAllFeaturedProducts(),
                            builder: (context, snapshot) {
                              const loader = EasyRVerticalProductShimmer();
                              final currency = ProfilesController.instance.preferredCurrency.value;
                              final nothingFound = Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                                  child: Text(
                                    AppLocalizations.of(context)!.noCurrencyProducts(currency),
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ),
                              );
                              final widget = EasyRCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot, loader: loader, nothingFound: nothingFound);

                              if(widget != null) return widget;

                              final searchedProducts = snapshot.data!.where((item) =>
                                item.title.toLowerCase().contains(controller.searchQuery.value.toLowerCase()) ||
                                (item.description == null ? false : item.description!.toLowerCase().contains(controller.searchQuery.value.toLowerCase()))).toList();
                              if (searchedProducts.isEmpty) return nothingFound;
                              return EasyRGridLayout(
                                itemCount: searchedProducts.length,
                                itemBuilder: (_, index) => EasyRProductCardVertical(
                                    product: searchedProducts[index]));
                            }
                          );
                        }
                    
                    
                        return EasyRGridLayout(
                            itemCount: productsSearch.length,
                            itemBuilder: (_, index) => EasyRProductCardVertical(
                                product: productsSearch[index]));
                      })
                    ]),
                  ),
                )),
          ),
        ],
      ),
    );
  }
}
