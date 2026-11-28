import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/features/frontshop/screens/product_details/product_detail.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Named-route entry point for deep links and banner taps targeting a product.
/// Expects Get.arguments to be the product ID string.
class ProductByIdScreen extends StatelessWidget {
  const ProductByIdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productId = Get.arguments as String?;
    if (productId == null || productId.isEmpty) {
      return const Scaffold(body: Center(child: Text('Product not found')));
    }
    return FutureBuilder<ProductModel?>(
      future: ProductRepository.instance.fetchProductById(productId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final product = snapshot.data;
        if (product == null) {
          return const Scaffold(body: Center(child: Text('Product not found')));
        }
        return ProductDetailScreen(product: product);
      },
    );
  }
}
