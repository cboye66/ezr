import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/appbar/tabbar.dart';
import 'package:easyriz/common/widgets/brands/brand_card.dart';
import 'package:easyriz/common/widgets/containers/search_container.dart';
import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:easyriz/common/widgets/shimmers/brand_shimmer.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/frontshop/controllers/brand_controller.dart';
import 'package:easyriz/features/frontshop/controllers/category_controller.dart';
import 'package:easyriz/features/frontshop/screens/brands_shops/brands_shops.dart';
import 'package:easyriz/features/frontshop/screens/brands_shops/brands_shops_products.dart';
import 'package:easyriz/features/frontshop/screens/store/widgets/category_tab.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:get/get.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final brandController = Get.put(FrontBrandController());
    final categories = FrontCategoryController.instance.featuredCategories;
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
          appBar: EasyRAppBar(
            title: Text(AppLocalizations.of(context)!.nFrontshop('store'),
                style: Theme.of(context).textTheme.headlineMedium),
            actions: [
              EasyRCartCounterIcon(
                  iconColor: EasyRColors.black, onPressed: () {})
            ],
          ),
          body: NestedScrollView(
              headerSliverBuilder: (_, innerBoxIsScrolled) {
                return [
                  SliverAppBar(
                    pinned: true,
                    floating: true,
                    backgroundColor: EasyRHelperFunctions.isDarkMode(context)
                        ? EasyRColors.black
                        : EasyRColors.white,
                    expandedHeight: 430,
                    flexibleSpace: Padding(
                        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                        child: ListView(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            children: [
                              const SizedBox(height: EasyRSizes.spaceBtwItems),
                              const EasyRSearchContainer(
                                  text: '',
                                  showBackground: false,
                                  padding: EdgeInsets.zero),
                              const SizedBox(
                                  height: EasyRSizes.spaceBtwSections),

                              EasyRAreaSectionHeading(
                                  title: AppLocalizations.of(context)!
                                      .nFrontshop('featuredBrands'),
                                  onPressed: () => Get.to(() =>
                                      const AllBrandsShopsScreen(
                                          showBackArrow: true))),
                              //EasyRAreaSectionHeading(title: 'Featured Brands', onPressed: () => Get.to(() => const AllBrandsShopsScreen(showBackArrow: true), transition: Transition.zoom, duration: const Duration(milliseconds: 300))),
                              const SizedBox(
                                  height: EasyRSizes.spaceBtwItems / 1.5),

                              Obx(() {
                                if (brandController.isLoading.value)
                                  return const EasyRBrandsShimmer();

                                if (brandController.featuredBrands.isEmpty) {
                                  return Center(
                                      child: Text(
                                          AppLocalizations.of(context)!
                                              .nFrontshop('noDataFound'),
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .apply(
                                                  color: EasyRColors.white)));
                                }

                                return EasyRGridLayout(
                                    itemCount:
                                        brandController.featuredBrands.length,
                                    mainAxisExtent: 80,
                                    itemBuilder: (_, index) {
                                      final brand =
                                          brandController.featuredBrands[index];
                                      return EasyRBrandCard(
                                          showBorder: true,
                                          brand: brand,
                                          onTap: () => Get.to(() =>
                                              BrandsShopsProducts(
                                                  brand: brand)));
                                      //return EasyRBrandCard(showBorder: true, brand: brand, onTap: () => Get.to(() => BrandsShopsProducts(brand: brand), transition: Transition.zoom, duration: const Duration(milliseconds: 300))  ,);
                                    });
                              }),
                            ])),
                    bottom: EasyRTabBar(
                        tabs: categories
                            .map((element) => Tab(child: Text(element.name)))
                            .toList()
                        // tabs :[
                        //   Tab(child: Text('Sports')),
                        //   Tab(child: Text('Furniture')),
                        //   Tab(child: Text('Electronics')),
                        //   Tab(child: Text('Clothes')),
                        //   Tab(child: Text('Cosmetics')),
                        // ]
                        ),
                  ),
                ];
              },
              body: TabBarView(
                  children: categories
                      .map((category) => EasyRCategoryTab(category: category))
                      .toList()
                  // [
                  //   EasyRCategoryTab(),
                  //   EasyRCategoryTab(),
                  //   EasyRCategoryTab(),
                  //   EasyRCategoryTab(),
                  //   EasyRCategoryTab(),
                  // ]
                  ))),
    );
  }
}
