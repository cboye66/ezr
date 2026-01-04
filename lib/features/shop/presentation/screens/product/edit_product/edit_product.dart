import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/controllers/product/edit_product_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/responsive/edit_product_desktop.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/responsive/edit_product_mobile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProductScreen extends StatelessWidget {
  const EditProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final  controller = Get.put(EditProductController());
    final product = Get.arguments;
    
    controller.initProductData(product);
    return EResponsiveTemplate2(desktop: EditProductDesktopScreen(product: product), mobile: EditProductMobileScreen(product: product));
  }
}