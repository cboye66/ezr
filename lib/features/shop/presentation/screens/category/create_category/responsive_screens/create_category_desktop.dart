import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/shop/presentation/screens/category/create_category/widgets/create_category_form.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class CreateCategoryDesktopScreen extends StatelessWidget {
  const CreateCategoryDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EasyRBreadcrumbsWithHeader(returnToPreviousScreen: true, heading: 'Create Category', breadcrumbItems: [BaseRoutes.categories, 'Create Category']),
              SizedBox(height: EasyRSizes.spaceBtwSections),

              // Form for Creating Category
              CreateCategoryForm(),
            ],
          ),
        ),
      ),
    );
  }
}