import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/layouts/wide_screen_wrapper.dart';
import 'package:easyriz/common/widgets/products/sortable/sortable_products.dart';
import 'package:easyriz/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:easyriz/features/frontshop/controllers/all_product_controller.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllProductsScreen extends StatelessWidget {
  const AllProductsScreen({super.key, required this.title, this.query, this.futureMethod});

  final String title;
  final String? query;
  final Future<List<ProductModel>>? futureMethod;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AllProductsController());
    return Scaffold(
      appBar: EasyRAppBar(title: Text(title, style: Theme.of(context).textTheme.headlineMedium,), showBackArrow: true),
      body: EasyRWideScreenWrapper(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
            child: FutureBuilder(
              future: futureMethod ?? controller.getAllProductsByQuery(query ?? ''),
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

                return EasyRSortableProducts(products: snapshot.data!);
              }
            ),
          ),
        ),
      )
    );
  }
}
