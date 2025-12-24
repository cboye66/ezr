import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/presentation/screens/product/create_product/responsive/create_product_desktop.dart';
import 'package:easyriz/features/shop/presentation/screens/product/create_product/responsive/create_product_mobile.dart';
import 'package:flutter/material.dart';

class CreateProductScreen extends StatelessWidget {
  const CreateProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate2(desktop: CreateProductDesktopScreen(), mobile: CreateProductMobileScreen());
  }
}