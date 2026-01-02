import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/presentation/screens/category/edit_category/reponsive_screens/edit_category_desktop.dart';
import 'package:easyriz/features/shop/presentation/screens/category/edit_category/reponsive_screens/edit_category_mobile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditCategoryScreen extends StatelessWidget {
  const EditCategoryScreen({super.key});

@override
  Widget build(BuildContext context) {
    final category = Get.arguments;
    return EResponsiveTemplate2(
      desktop: EditCategoryDesktopScreen(category: category,),
      mobile: EditCategoryMobileScreen(category: category,),
    );
  }
}
