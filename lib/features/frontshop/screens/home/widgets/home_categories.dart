import 'package:easyriz/common/widgets/image_texts/vertical_image_text.dart';
import 'package:easyriz/common/widgets/shimmers/category_shimmer.dart';
import 'package:easyriz/features/frontshop/controllers/category_controller.dart';
import 'package:easyriz/features/frontshop/screens/sub_category/sub_categories.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final categoryController = Get.put(FrontCategoryController());
    return Obx(() {
      if (categoryController.isLoading.value) {
        return const EasyRCateogryShimmer();
      }

      if (categoryController.featuredCategories.isEmpty) {
        return Center(
            child: Text(AppLocalizations.of(context)!.nFrontshop('noDataFound'),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .apply(color: Colors.white)));
      }
      return SizedBox(
        height: 125,
        child: ListView.builder(
          shrinkWrap: true,
          itemBuilder: (_, index) {
            final category = categoryController.featuredCategories[index];
            return EasyRVerticalImageText(
                textColor: Colors.white,
                backgroundColor: Colors.white,
                image: category.image,
                title: category.name,
                onTap: () => Get.to(() => SubCategoriesScreen(category: category), transition: Transition.zoom, duration: const Duration(milliseconds: 300)));
          },
          itemCount: categoryController.featuredCategories.length,
          scrollDirection: Axis.horizontal,
        ),
      );
    });
  }
}
