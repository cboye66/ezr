import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/brands/brand_card.dart';
import 'package:easyriz/common/widgets/products/sortable/sortable_products.dart';
import 'package:easyriz/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:easyriz/features/frontshop/controllers/brand_controller.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
import 'package:flutter/material.dart';

class BrandsShopsProducts extends StatelessWidget {
  const BrandsShopsProducts({super.key, required this.brand});

  final BrandModel brand;
  @override
  Widget build(BuildContext context) {
    final controller = FrontBrandController.instance;
    final currency = ProfilesController.instance.preferredCurrency.value;
    final nothingFound = Padding(
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Text(
        AppLocalizations.of(context)!.noCurrencyProductsIn(brand.name, currency),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
    return Scaffold(
      appBar: EasyRAppBar(title: Text(brand.name, style: Theme.of(context).textTheme.headlineMedium,), showBackArrow: true,),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              EasyRBrandCard(showBorder: true, brand: brand),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
              FutureBuilder(
                future: controller.getBrandProducts(brandName: brand.name),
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