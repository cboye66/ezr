import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/features/shop/controllers/product/edit_product_controller.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class ProductCategories extends StatelessWidget {
  const ProductCategories({super.key, required this.product});

  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    final editProductController = Get.put(EditProductController());

    return EasyRoundedContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppLocalizations.of(context)!.nProducts('categories'),
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: EasyRSizes.spaceBtwItems),

          FutureBuilder(
              future: editProductController.loadSelectedCategories(product.id!),
              builder: (context, asyncSnapshot) {
                final widget = EasyRCloudHelperFunctions.checkMultiRecordState(
                    snapshot: asyncSnapshot);
                return MultiSelectDialogField(
                  buttonText: Text(AppLocalizations.of(context)!
                      .nProducts('selectCategories')),
                  title: Text(
                      AppLocalizations.of(context)!.nProducts('categories')),
                  initialValue: widget != null ? [] : List<CategoryModel>.from(
                      editProductController.selectedCategories),
                  items: CategoryController.instance.allItems
                      .map((category) =>
                          MultiSelectItem(category, category.name))
                      .toList(),
                  onConfirm: (values) {
                    EditProductController.instance.selectedCategories
                        .assignAll(values as List<CategoryModel>);
                    if ((values as List).isNotEmpty) {
                      editProductController.showCategoryError.value = false;
                    }
                  },
                  listType: MultiSelectListType.CHIP,
                );
              }),
          Obx(() => editProductController.showCategoryError.value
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
