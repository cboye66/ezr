import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/presentation/screens/category/create_category/responsive_screens/create_category_desktop.dart';
import 'package:flutter/material.dart';

class CreateCategoryScreen extends StatelessWidget {
  const CreateCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate2(
      desktop: CreateCategoryDesktopScreen(),
      mobile: CreateCategoryDesktopScreen(),
    );
  }
}
