import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/features/shop/presentation/screens/category/all_category/widget/category_table.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoriesTabletScreen extends StatelessWidget {
  const CategoriesTabletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const EasyRBreadcrumbsWithHeader(
                heading: 'Categories', breadcrumbItems: ['Categories']),
            const SizedBox(height: EasyRSizes.spaceBtwSections),
            EasyRoundedContainer(
                child: Column(
              children: [
                EasyRTableHeader(
                  buttonText: 'Create New Category',
                  onPressed: () => Get.toNamed(BaseRoutes.createCategory),
                ),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
                const CategoryTable(),
              ],
            )),
          ],
        ));
  }
}
