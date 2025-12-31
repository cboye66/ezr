import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/presentation/screens/category/all_category/responsive_screens/categories_desktop.dart';
import 'package:easyriz/features/shop/presentation/screens/category/all_category/responsive_screens/categories_mobile.dart';
import 'package:easyriz/features/shop/presentation/screens/category/all_category/responsive_screens/categories_tablet.dart';
import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(
        desktop: CategoriesDesktopScreen(),
        tablet: CategoriesTabletScreen(),
        mobile: CategoriesMobileScreen());
  }
}
