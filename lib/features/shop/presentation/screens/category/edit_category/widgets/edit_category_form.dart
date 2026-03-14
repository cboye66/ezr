import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/image_uploader.dart';
import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/features/shop/controllers/category/edit_category_controller.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../../l10n/app_localizations.dart';

class EditCategoryForm extends StatelessWidget {
  const EditCategoryForm({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final editController = Get.put(EditCategoryController());
    editController.init(category);
    final categoryController = Get.put(CategoryController());
    return EasyRoundedContainer(
      width: 500,
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Form(
        key: editController.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: EasyRSizes.sm),
            Text(AppLocalizations.of(context)!.nCategories('update'),
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: EasyRSizes.spaceBtwSections),
            TextFormField(
              controller: editController.name,
              validator: (value) => EasyRValidator.validateEmptyText(
                  AppLocalizations.of(context)!.name, value),
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.nCategories('name'),
                prefixIcon: const Icon(Iconsax.category),
              ),
              //onChanged: (value) => editController.name = value!,
              //initialValue: category.name,
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            Obx(
              () => categoryController.isLoading.value
                  ? const EasyRShimmerEffect(width: double.infinity, height: 55)
                  : DropdownButtonFormField(
                      decoration: const InputDecoration(
                        hintText: 'Parent Category',
                        labelText: 'Parent Category',
                        prefixIcon: Icon(Iconsax.hierarchy_square),
                      ),
                      //initialValue: editController.selectedParent.value,

                      initialValue:
                          editController.selectedParent.value.id!.isNotEmpty
                              ? editController.selectedParent.value
                              : null,
                      onChanged: (newValue) =>
                          editController.selectedParent.value = newValue!,
                      items: categoryController.allItems.concat([CategoryModel.empty()])
                          .map((item) => DropdownMenuItem(
                              value: item,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [Text(item.name)],
                              )))
                          .toList()),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            Obx(
              () => EasyRImageUploader(
                width: 80,
                height: 80,
                image: editController.imageURL.value.isNotEmpty
                    ? editController.imageURL.value
                    : EasyRImages.defaultImage,
                imageType: editController.imageURL.value.isNotEmpty
                    ? ImageType.network
                    : ImageType.asset,
                onIconButtonPressed: () => editController.pickImage(),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            Obx(
              () => CheckboxMenuButton(
                  value: editController.isFeatured.value,
                  onChanged: (value) =>
                      editController.isFeatured.value = value ?? false,
                  child: Text(AppLocalizations.of(context)!.featured)),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: EasyRColors.buttonPrimary),
                  onPressed: () {
                    editController.updateCategory(category);
                    Get.back();
                  },
                  child: Text(
                      AppLocalizations.of(context)!.nCategories('update'))),
            ),
          ],
        ),
      ),
    );
  }
}
