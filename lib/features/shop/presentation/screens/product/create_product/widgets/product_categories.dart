import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/features/shop/controllers/product/create_product_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class ProductCategories extends StatelessWidget {
  const ProductCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final categoriesController = Get.put(CategoryController());
    final createController = Get.find<CreateProductController>();

    if (categoriesController.allItems.isEmpty) {
      categoriesController.fetchItems();
    }

    return EasyRoundedContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppLocalizations.of(context)!.nProducts('categories'),
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          Obx(
            () => categoriesController.isLoading.value
                ? const EasyRShimmerEffect(width: double.infinity, height: 50)
                : MultiSelectDialogField(
                    buttonText: Text(AppLocalizations.of(context)!
                        .nProducts('selectCategories')),
                    title: Text(
                        AppLocalizations.of(context)!.nProducts('categories')),
                    items: categoriesController.allItems
                        .map((category) =>
                            MultiSelectItem(category, category.name))
                        .toList(),
                    onConfirm: (values) {
                      createController.selectedCategories.assignAll(values);
                      if (values.isNotEmpty) {
                        createController.showCategoryError.value = false;
                      }
                    },
                    listType: MultiSelectListType.CHIP,
                  ),
          ),
          Obx(() => createController.showCategoryError.value
              ? Padding(
                  padding: const EdgeInsets.only(top: 6, left: 12),
                  child: Text(
                    AppLocalizations.of(context)!.nProducts('selectCategory'),
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontSize: 12),
                  ),
                )
              : const SizedBox.shrink()),
        ],
      ),
    );
  }
}
