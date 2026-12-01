import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/containers/search_container.dart';
import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:easyriz/common/widgets/shimmers/brand_shimmer.dart';
import 'package:easyriz/common/widgets/shops/shop_card.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/frontshop/controllers/shop_controller.dart';
import 'package:easyriz/features/frontshop/screens/all_shops/shops_products.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllFrontShopsScreen extends StatelessWidget {
  const AllFrontShopsScreen({super.key, this.showBackArrow = false});

  final bool showBackArrow;
  @override
  Widget build(BuildContext context) {
    final shopController = Get.put(FrontShopController());
    return Scaffold(
      appBar: EasyRAppBar(
        title: Text(
          //AppLocalizations.of(context)!.nFrontshop('brandsAndShops'),
          AppLocalizations.of(context)!.nFrontshop('shops'),
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        showBackArrow: showBackArrow,
        actions: showBackArrow ? [] : [ const EasyRCartCounterIcon(iconColor: EasyRColors.black)],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              EasyRSearchContainer(
                text: 'Search shops ...',
                useFormField: true,
                padding: EdgeInsets.zero,
                searchTextController: shopController.searchTextController,
                searchOnChanged: (value) => shopController.searchQuery.value = value,
              ),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              EasyRAreaSectionHeading(
                  title: AppLocalizations.of(context)!.checkProductsByShop,
                  showActionButton: false),
              const SizedBox(height: EasyRSizes.spaceBtwItems),

              Obx(() {
                if (shopController.isLoading.value) return const EasyRBrandsShimmer();

                if (shopController.allShops.isEmpty) {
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
                var shopSearch = shopController.allShops.toList();
                if(shopController.searchQuery.value.length > 2) {
                  shopSearch = shopController.allShops.where((item) => item.businessName.toLowerCase().contains(shopController.searchQuery.value.toLowerCase())).toList();
                }

                return EasyRGridLayout(
                    itemCount: shopSearch.length,
                    mainAxisExtent: 80,
                    itemBuilder: (_, index) {
                      final shop = shopSearch[index];
                      return EasyRShopCard(
                          showBorder: true,
                          shop: shop,
                          onTap: () => Get.to(
                              () => ShopsProducts(shop: shop),
                              transition: Transition.zoom,
                              duration: const Duration(milliseconds: 300)));
                    });
              }),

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
