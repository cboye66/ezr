import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/brands/brand_card.dart';
import 'package:easyriz/common/widgets/products/sortable/sortable_products.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class BrandsShopsProducts extends StatelessWidget {
  const BrandsShopsProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EasyRAppBar(title: Text('Nike', style: Theme.of(context).textTheme.headlineMedium,), showBackArrow: true,),
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              EasyRBrandCard(showBorder: true),
              SizedBox(height: EasyRSizes.spaceBtwSections,),

              EasyRSortableProducts()
            ],
          ),        
        ),
      ),
    );
  }
}