import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/products/sortable/sortable_products.dart';
import 'package:easyriz/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:easyriz/features/frontshop/controllers/all_product_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: FutureBuilder(
            future: futureMethod ?? controller.getAllProductsByQuery(query ?? ''),
            builder: (context, snapshot) {
              const loader = EasyRVerticalProductShimmer();
              // if(snapshot.connectionState == ConnectionState.waiting) {
              //   return loader;
              // }

              // if(!snapshot.hasData || snapshot.data == null || snapshot.data!.isEmpty) {
              //   return Center(child: Text('No products found!', style: Theme.of(context).textTheme.bodyMedium!.apply(color: Colors.white)));
              // }

              // if(snapshot.hasError) {
              //   return Center(child: Text('Error: Something went wrong ${snapshot.error}', style: Theme.of(context).textTheme.bodyMedium!.apply(color: Colors.white)));
              // }
              final widget = EasyRCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot, loader: loader);

              if(widget != null) return widget;
              
              return EasyRSortableProducts(products: snapshot.data!); 
            }
          ),
        ),
      )
    );
  }
}
