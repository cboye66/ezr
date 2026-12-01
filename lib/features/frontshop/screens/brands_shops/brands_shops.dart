import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/brands/brand_card.dart';
import 'package:easyriz/common/widgets/containers/search_container.dart';
import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:easyriz/common/widgets/shimmers/brand_shimmer.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/frontshop/controllers/brand_controller.dart';
import 'package:easyriz/features/frontshop/screens/brands_shops/brands_shops_products.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get/get.dart';

class AllBrandsShopsScreen extends StatelessWidget {
  const AllBrandsShopsScreen({super.key, this.showBackArrow = false});

  final bool showBackArrow;
  @override
  Widget build(BuildContext context) {
    final brandController = Get.put(FrontBrandController());
    return Scaffold(
      appBar: EasyRAppBar(
        title: Text(
          //AppLocalizations.of(context)!.nFrontshop('brandsAndShops'),
          "Brands",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        showBackArrow: showBackArrow,
        actions: showBackArrow
            ? []
            : [
                EasyRCartCounterIcon(
                    iconColor: EasyRColors.black)
              ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              EasyRAreaSectionHeading(
                  title: AppLocalizations.of(context)!.nFrontshop('brands'),
                  showActionButton: false),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              EasyRSearchContainer(
                text: AppLocalizations.of(context)!.searchBrands,
                useFormField: true,
                padding: EdgeInsets.zero,
                searchTextController: brandController.searchTextController,
                searchOnChanged: (value) => brandController.searchQuery.value = value,
              ),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              Obx(() {
                if (brandController.isLoading.value)
                  return const EasyRBrandsShimmer();

                if (brandController.allBrands.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                    child: Text(
                      AppLocalizations.of(context)!.noCurrencyProducts(
                        ProfilesController.instance.preferredCurrency.value,
                      ),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  );
                }
                var brandSearch = brandController.allBrands.filter((item) => item.isFeatured).toList();
                if(brandController.searchQuery.value.length > 2) {
                  brandSearch = brandController.allBrands.filter((item) => item.name.toLowerCase().contains(brandController.searchQuery.value.toLowerCase())).toList();
                }

                return EasyRGridLayout(
                    itemCount: brandSearch.length,
                    mainAxisExtent: 90,
                    itemBuilder: (_, index) {
                      final brand = brandSearch[index];
                      return EasyRBrandCard(
                          showBorder: true,
                          brand: brand,
                          onTap: () => Get.to(
                              () => BrandsShopsProducts(brand: brand),
                              transition: Transition.zoom,
                              duration: const Duration(milliseconds: 300)));
                    });
              }),
              // EasyRGridLayout(
              //   itemCount: 6,
              //   mainAxisExtent: 80,
              //   itemBuilder: (context, index) => EasyRBrandCard(
              //     showBorder: true, onTap:() =>
              //     Get.to(
              //       () => const BrandsShopsProducts(),
              //       transition: Transition.zoom,
              //       duration: const Duration(milliseconds: 300)
              //     )
              //   )
              // ),
              
              // const SizedBox(height: EasyRSizes.spaceBtwSections * 1.2),

              // EasyRAreaSectionHeading(
              //     title: AppLocalizations.of(context)!.nFrontshop('shops'),
              //     showActionButton: false),
              // const SizedBox(height: EasyRSizes.spaceBtwItems),

              // Obx(() {
              //   if (brandController.isLoading.value) return const EasyRBrandsShimmer();

              //   if (brandController.allBrands.isEmpty) {
              //     return Center(
              //         child: Text(
              //             AppLocalizations.of(context)!
              //                 .nFrontshop('noDataFound'),
              //             style: Theme.of(context)
              //                 .textTheme
              //                 .bodyMedium!
              //                 .apply(color: EasyRColors.white)));
              //   }

              //   return EasyRGridLayout(
              //       itemCount: brandController.allBrands.length,
              //       mainAxisExtent: 80,
              //       itemBuilder: (_, index) {
              //         final brand = brandController.allBrands[index];
              //         return EasyRBrandCard(
              //             showBorder: true,
              //             brand: brand,
              //             onTap: () => Get.to(
              //                 () => BrandsShopsProducts(brand: brand),
              //                 transition: Transition.zoom,
              //                 duration: const Duration(milliseconds: 300)));
              //       });
              // }),

              // EasyRGridLayout(
              //   itemCount: 8,
              //   mainAxisExtent: 80,
              //   itemBuilder: (context, index) => EasyRBrandCard(
              //     showBorder: true, onTap:() =>
              //     Get.to(
              //       () => const BrandsShopsProducts(),
              //       transition: Transition.zoom,
              //       duration: const Duration(milliseconds: 300)
              //     )
              //   )
              // )
            ],
          ),
        ),
      ),
    );
  }
}
