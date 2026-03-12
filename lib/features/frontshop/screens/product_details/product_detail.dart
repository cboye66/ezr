import 'package:easyriz/features/frontshop/screens/cart/cart.dart';
import 'package:easyriz/features/frontshop/screens/product_details/widgets/bottom_add_to_cart_widget.dart';
import 'package:easyriz/features/frontshop/screens/product_details/widgets/product_detail_image_slider.dart';
import 'package:easyriz/features/frontshop/screens/product_details/widgets/product_meta_data.dart';
import 'package:easyriz/features/frontshop/screens/product_details/widgets/rating_share_widget.dart';
import 'package:easyriz/features/frontshop/screens/product_details/widgets/product_attributes.dart';
import 'package:easyriz/features/frontshop/screens/product_details/widgets/product_description.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/utils/constants/enums.dart';

import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/texts/section_heading.dart';
import '../product_review/product_review.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return Scaffold(
      bottomNavigationBar: EasyRBottomAddToCart(product: product),
      body: SingleChildScrollView(
        child: Column(
          /// product image slider
          children: [
            EasyRProductImageSlider(product: product),

            /// product details
            Padding(
              padding: const EdgeInsets.only(
                  right: EasyRSizes.defaultSpace,
                  left: EasyRSizes.defaultSpace,
                  bottom: EasyRSizes.spaceBtwSections),
              child: Column(
                children: [
                  const EasyRatingAndShare(),

                  EasyRProductMetaData(product: product),

                  /// Attributes
                  
                  if(product.productType == ProductType.variable.toString()) EasyRProductAttributes(product: product),
                  if(product.productType == ProductType.variable.toString()) const SizedBox(height: EasyRSizes.spaceBtwSections),

                  SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => Get.to(const CartScreen()), child: const Text('Checkout')),),

                  /// Description
                  EasyRProductDescription(description:  product.description ?? ''),
                  const SizedBox(height: EasyRSizes.spaceBtwSections),

                  /// Reviews
                  // const EasyRProductReviews(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const EasyRSectionHeading(title: 'Reviews (199)',),
                      IconButton(
                        onPressed: () =>  Get.to(() => const EasyRProductReviewScreen()),
                        icon: const Icon(Icons.arrow_forward),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}