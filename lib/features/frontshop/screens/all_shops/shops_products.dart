import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/products/sortable/sortable_products.dart';
import 'package:easyriz/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:easyriz/common/widgets/shops/shop_card.dart';
import 'package:easyriz/features/frontshop/controllers/shop_controller.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class ShopsProducts extends StatelessWidget {
  const ShopsProducts({super.key, required this.shop});

  final SettingsModel shop;
  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<FrontShopController>()
        ? FrontShopController.instance
        : Get.put(FrontShopController());
    final currency = ProfilesController.instance.preferredCurrency.value;
    final nothingFound = Padding(
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Text(
        AppLocalizations.of(context)!.noCurrencyProducts(currency),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
    return Scaffold(
      appBar: EasyRAppBar(
        title: Text(shop.businessName, style: Theme.of(context).textTheme.headlineMedium),
        showBackArrow: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            tooltip: 'Share shop',
            onPressed: () => SharePlus.instance.share(ShareParams(
              text: 'Check out ${shop.businessName} on EasyRiz!\nhttps://easyriz.com/shop/${shop.userId}',
            )),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              EasyRShopCard(showBorder: true, shop: shop),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
              SizedBox(
                width: double.infinity,
                child: Text(
                  'Products',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.start,
                ),
              ),
              FutureBuilder(
                future: controller.getShopProducts(shopOwner: shop.userId),
                builder: (context, snapshot) {
                  const loader = EasyRVerticalProductShimmer();
                  final widget = EasyRCloudHelperFunctions.checkMultiRecordState(
                    snapshot: snapshot, loader: loader, nothingFound: nothingFound);
                  if (widget != null) return widget;
                  return EasyRSortableProducts(products: snapshot.data!);
                }
              )
            ],
          ),
        ),
      ),
    );
  }
}