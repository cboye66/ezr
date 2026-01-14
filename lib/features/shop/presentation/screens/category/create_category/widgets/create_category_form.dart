import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/image_uploader.dart';
import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/features/shop/controllers/category/create_category_controller.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../../l10n/app_localizations.dart';

class CreateCategoryForm extends StatelessWidget {
  const CreateCategoryForm({super.key});

  @override
  Widget build(BuildContext context) {
    final createController = Get.put(CreateCategoryController());
    final categoryController = Get.put(CategoryController());

    return EasyRoundedContainer(
      width: 500,
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Form(
        key: createController.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: EasyRSizes.sm),
            Text(AppLocalizations.of(context)!.nCategories('create'),
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: EasyRSizes.spaceBtwSections),
            TextFormField(
              controller: createController.name,
              validator: (value) => EasyRValidator.validateEmptyText(
                  AppLocalizations.of(context)!.name, value),
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.nCategories('name'),
                prefixIcon: const Icon(Iconsax.category),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            Obx(
              () => categoryController.isLoading.value
                  ? const EasyRShimmerEffect(width: double.infinity, height: 55)
                  : DropdownButtonFormField(
                      decoration: const InputDecoration(
                        hintText: 'Parent Category',
                        labelText: 'Parent Category',
                        prefixIcon: Icon(Iconsax.bezier),
                      ),
                      onChanged: (newValue) =>
                          createController.selectedParent.value = newValue!,
                      items: categoryController.allItems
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
                image: createController.imageURL.value.isNotEmpty
                    ? createController.imageURL.value
                    : EasyRImages.defaultImage,
                imageType: createController.imageURL.value.isNotEmpty
                    ? ImageType.network
                    : ImageType.asset,
                onIconButtonPressed: () => createController.pickImage(),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            Obx(
              () => CheckboxMenuButton(
                  value: createController.isFeatured.value,
                  onChanged: (value) =>
                      createController.isFeatured.value = value ?? false,
                  child: Text(AppLocalizations.of(context)!.featured)),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  onPressed: () {
                    createController.createCategory();
                    Get.back();
                  },
                  child: Text(
                      AppLocalizations.of(context)!.nCategories('create'))),
            ),
          ],
        ),
      ),
    );
  }
}
