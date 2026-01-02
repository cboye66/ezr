import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/common/widgets/loaders/animation_loader.dart';
import 'package:easyriz/common/widgets/loaders/loader_animation.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/category/all_category/widget/category_table.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoriesMobileScreen extends StatelessWidget {
  const CategoriesMobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CategoryController());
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
                  buttonText: 'New Category',
                  onPressed: () => Get.toNamed(BaseRoutes.createCategory),
                  searchTextController: controller.searchTextController,
                  searchOnChanged: (query) => controller.searchQuery(query),
                ),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
                Obx( 
                  () { 
                    if(controller.isLoading.value) return kIsWeb ?  EasyRAnimationLoaderWidget(animation: EasyRImages.packageAnimation, text: 'No categories found', height: 200, width: 200) : const EasyRLoaderAnimation();
                    //SizedBox.shrink(child: Text('${controller.isLoading.value}'));
                    return const CategoryTable();
                  }
                )
              ],
            )),
          ],
        ));
  }
}
