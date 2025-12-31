import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/features/shop/presentation/screens/category/edit_category/widgets/edit_category_form.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../../../../../../../common/widgets/breadcrumbs/breadcrumbs_with_header.dart';

class EditCategoryTabletScreen extends StatelessWidget {
  const EditCategoryTabletScreen({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EasyRBreadcrumbsWithHeader(returnToPreviousScreen: true, heading: ' Edit Category', breadcrumbItems: [BaseRoutes.categories, 'Edit Category']),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              // Form for Creating Category
              EditCategoryForm(category: category,),
            ],
          ),
        ),
      )
    );
  }
}

