import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/products/sortable/sortable_products.dart';
import 'package:easyriz/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:easyriz/common/widgets/shops/shop_card.dart';
import 'package:easyriz/features/frontshop/controllers/shop_controller.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
import 'package:flutter/material.dart';

class ShopsProducts extends StatelessWidget {
  const ShopsProducts({super.key, required this.shop});

  final SettingsModel shop;
  @override
  Widget build(BuildContext context) {
    final controller = FrontShopController.instance;
    return Scaffold(
      appBar: EasyRAppBar(title: Text(shop.businessName, style: Theme.of(context).textTheme.headlineMedium,), showBackArrow: true,),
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
                  final widget = EasyRCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot, loader: loader);

                  if(widget != null) return widget;

                  final shopsProducts = snapshot.data!;
                  return EasyRSortableProducts(products: shopsProducts);
                  
                }
              )
            ],
          ),        
        ),
      ),
    );
  }
}