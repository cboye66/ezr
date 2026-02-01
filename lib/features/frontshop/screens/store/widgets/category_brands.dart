import 'dart:math';

import 'package:easyriz/common/widgets/brands/brand_showcase.dart';
import 'package:easyriz/common/widgets/shimmers/boxes_shimmer.dart';
import 'package:easyriz/common/widgets/shimmers/list_tile_shimmer.dart';
import 'package:easyriz/features/frontshop/controllers/brand_controller.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
import 'package:flutter/material.dart';

class CategoryBrands extends StatelessWidget {
  const CategoryBrands({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final controller = FrontBrandController.instance;
    return FutureBuilder(
      future: controller.getBrandsForCategory(category.id!),
      builder: (context, snapshot) {
        const loader = Column(
          children: [
            EasyRListTileShimmer(),
            SizedBox(height: EasyRSizes.spaceBtwItems),
            EasyRBoxesShimmer(),
            SizedBox(height: EasyRSizes.spaceBtwItems),
          ],  
        );

        final widget = EasyRCloudHelperFunctions.checkMultiRecordState(snapshot:  snapshot, loader: loader);
        if (widget != null) {
          return widget;
        }
        final brands = snapshot.data!;

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: brands.length,
          itemBuilder: (_, index) {
            final brand = brands[index];
            return FutureBuilder(
              future: controller.getBrandProducts(brandName: brand.name, limit: 3),
              builder: (context, asyncSnapshot) {
                final widget = EasyRCloudHelperFunctions.checkMultiRecordState(snapshot:  asyncSnapshot, loader: loader);
                if (widget != null) {
                  return widget;
                }
                final products = asyncSnapshot.data!;                
                return EasyRBrandShowCase(brand: brand, images: products.map((element) => element.thumbnail).toList(),);
              }
            );
          // return Padding(
          //   padding: const EdgeInsets.only(bottom: EasyRSizes.spaceBtwItems),
          //   child: EasyRBrandShowCase(
          //     title: brand.name,
          //     images: [
          //       brand.imageUrl ?? EasyRImages.productImage1,
          //       brand.imageUrl ?? EasyRImages.productImage1,
          //       brand.imageUrl ?? EasyRImages.productImage1,
          //     ],
          //   ),
          // );
          },
        );
      }
    );
  }
}