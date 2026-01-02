import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/features/shop/presentation/screens/brands/edit_brand/responsive/edit_brand_desktop.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditBrandScreen extends StatelessWidget {
  const EditBrandScreen({super.key});


  @override
  Widget build(BuildContext context) {
    //final brand = Get.arguments;
    final BrandModel brand = BrandModel(id: 'id', name: 'Bname', image: 'Bimage');
    return EResponsiveTemplate2(desktop: EditBrandDesktopScreen(brand: brand));
  }
}