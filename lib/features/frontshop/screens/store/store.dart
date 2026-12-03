import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/appbar/tabbar.dart';
import 'package:easyriz/common/widgets/brands/brand_card.dart';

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
    final isDesktop = MediaQuery.of(context).size.width >= EasyRSizes.desktopScreenSize;

    if (isDesktop) {
      return _DesktopStoreLayout(
        brandController: brandController,
        categories: categories,
      );
    }

    return _MobileStoreLayout(
      brandController: brandController,
      categories: categories,
    );
  }
}

class _BrandsSidebar extends StatelessWidget {
  const _BrandsSidebar({required this.brandController});
  final FrontBrandController brandController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EasyRAreaSectionHeading(
          title: AppLocalizations.of(context)!.nFrontshop('featuredBrands'),
          onPressed: () => Get.to(
            () => const AllBrandsShopsScreen(showBackArrow: true),
            transition: Transition.zoom,
            duration: const Duration(milliseconds: 300),
          ),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems / 1.5),
        Obx(() {
          if (brandController.isLoading.value) return const EasyRBrandsShimmer();
          if (brandController.featuredBrands.isEmpty) return const SizedBox.shrink();
          return EasyRGridLayout(
            itemCount: brandController.featuredBrands.length,
            mainAxisExtent: 80,
            itemBuilder: (_, index) {
              final brand = brandController.featuredBrands[index];
              return EasyRBrandCard(
                showBorder: true,
                brand: brand,
                onTap: () => Get.to(
                  () => BrandsShopsProducts(brand: brand),
                  transition: Transition.zoom,
                  duration: const Duration(milliseconds: 300),
                ),
              );
            },
          );
        }),
      ],
    );
  }
}

class _MobileStoreLayout extends StatelessWidget {
  const _MobileStoreLayout({required this.brandController, required this.categories});
  final FrontBrandController brandController;
  final List categories;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: EasyRAppBar(
          title: Text(
            AppLocalizations.of(context)!.nFrontshop('store'),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: [EasyRCartCounterIcon(iconColor: EasyRColors.black)],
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
                      _BrandsSidebar(brandController: brandController),
                    ],
                  ),
                ),
                bottom: EasyRTabBar(
                  tabs: categories.map((element) => Tab(child: Text(element.name))).toList(),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: categories.map((category) => EasyRCategoryTab(category: category)).toList(),
          ),
        ),
      ),
    );
  }
}

class _DesktopStoreLayout extends StatelessWidget {
  const _DesktopStoreLayout({required this.brandController, required this.categories});
  final FrontBrandController brandController;
  final List categories;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: EasyRAppBar(
          title: Text(
            AppLocalizations.of(context)!.nFrontshop('store'),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: [EasyRCartCounterIcon(iconColor: EasyRColors.black)],
        ),
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 280,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                child: _BrandsSidebar(brandController: brandController),
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(
              child: Column(
                children: [
                  EasyRTabBar(
                    tabs: categories.map((element) => Tab(child: Text(element.name))).toList(),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: categories
                          .map((category) => EasyRCategoryTab(category: category))
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
