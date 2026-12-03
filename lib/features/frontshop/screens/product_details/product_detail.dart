import 'package:easyriz/features/frontshop/screens/product_details/widgets/bottom_add_to_cart_widget.dart';
import 'package:easyriz/features/frontshop/screens/product_details/widgets/product_detail_image_slider.dart';
import 'package:easyriz/features/frontshop/screens/product_details/widgets/product_meta_data.dart';
import 'package:easyriz/features/frontshop/screens/product_details/widgets/rating_share_widget.dart';
import 'package:easyriz/features/frontshop/screens/product_details/widgets/product_attributes.dart';
import 'package:easyriz/features/frontshop/screens/product_details/widgets/product_description.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/enums.dart';

import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/texts/section_heading.dart';
import '../product_review/product_review.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= EasyRSizes.desktopScreenSize;
    if (isDesktop) {
      return _DesktopLayout(product: product);
    }
    return _MobileLayout(product: product);
  }
}

class _MobileLayout extends StatelessWidget {
  const _MobileLayout({required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: EasyRBottomAddToCart(product: product),
      body: SingleChildScrollView(
        child: Column(
          children: [
            EasyRProductImageSlider(product: product),
            _ProductDetails(product: product),
          ],
        ),
      ),
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  const _DesktopLayout({required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: EasyRProductImageSlider(product: product),
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(
            flex: 6,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EasyRatingAndShare(productId: product.id ?? ''),
                  EasyRProductMetaData(product: product),
                  if (product.productType == ProductType.variable.toString())
                    EasyRProductAttributes(product: product),
                  if (product.productType == ProductType.variable.toString())
                    const SizedBox(height: EasyRSizes.spaceBtwSections),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Get.toNamed(BaseRoutes.cartItems),
                      child: const Text('Checkout'),
                    ),
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  // Inline add-to-cart row (replaces bottomNavigationBar)
                  EasyRBottomAddToCart(product: product),
                  const SizedBox(height: EasyRSizes.spaceBtwSections),
                  EasyRProductDescription(description: product.description ?? ''),
                  const SizedBox(height: EasyRSizes.spaceBtwSections),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const EasyRSectionHeading(title: 'Reviews'),
                      IconButton(
                        onPressed: () => Get.to(() => EasyRProductReviewScreen(productId: product.id ?? '')),
                        icon: const Icon(Icons.arrow_forward),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductDetails extends StatelessWidget {
  const _ProductDetails({required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        right: EasyRSizes.defaultSpace,
        left: EasyRSizes.defaultSpace,
        bottom: EasyRSizes.spaceBtwSections,
      ),
      child: Column(
        children: [
          EasyRatingAndShare(productId: product.id ?? ''),
          EasyRProductMetaData(product: product),
          if (product.productType == ProductType.variable.toString())
            EasyRProductAttributes(product: product),
          if (product.productType == ProductType.variable.toString())
            const SizedBox(height: EasyRSizes.spaceBtwSections),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Get.toNamed(BaseRoutes.cartItems),
              child: const Text('Checkout'),
            ),
          ),
          EasyRProductDescription(description: product.description ?? ''),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const EasyRSectionHeading(title: 'Reviews'),
              IconButton(
                onPressed: () => Get.to(() => EasyRProductReviewScreen(productId: product.id ?? '')),
                icon: const Icon(Icons.arrow_forward),
              ),
            ],
          )
        ],
      ),
    );
  }
}
