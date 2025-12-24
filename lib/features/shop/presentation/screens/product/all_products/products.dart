import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/presentation/screens/product/all_products/responsive/products_desktop.dart';
import 'package:easyriz/features/shop/presentation/screens/product/all_products/responsive/products_mobile.dart';
import 'package:easyriz/features/shop/presentation/screens/product/all_products/responsive/products_tablet.dart';
import 'package:flutter/material.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(desktop: ProductsDesktopScreen(), tablet: ProductsTabletScreen(), mobile: ProductsMobileScreen());
  }
}