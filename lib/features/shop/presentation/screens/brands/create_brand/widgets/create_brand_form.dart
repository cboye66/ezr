import 'package:easyriz/common/widgets/chips/rounded_choice_chips.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/image_uploader.dart';
import 'package:easyriz/features/shop/controllers/brand/create_brand_controller.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CreateBrandForm extends StatelessWidget {
  const CreateBrandForm({super.key});

  @override
  Widget build(BuildContext context) {
    final createController = Get.put(CreateBrandController());
    return EasyRoundedContainer(
      width: 500,
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Form(
        key: createController.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: EasyRSizes.sm),
            Text(AppLocalizations.of(context)!.nBrands('new'), style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: EasyRSizes.spaceBtwSections),
            TextFormField(
              controller: createController.name,
              validator: (value) => EasyRValidator.validateEmptyText('Name', value),
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.nBrands('name'),
                prefixIcon: const Icon(Iconsax.box)
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            Text(AppLocalizations.of(context)!.nCategories('select2'), style: Theme.of(context).textTheme.titleMedium),

            const SizedBox(height: EasyRSizes.spaceBtwInputFields / 2),

            Obx(
              () => Wrap(
                spacing: EasyRSizes.sm,
                runSpacing: EasyRSizes.sm,
                children: CategoryController.instance.allItems.map((element) => 
                  Padding(
                    padding: const EdgeInsets.only(bottom: EasyRSizes.sm),
                    child: EasyRChoiceChip(
                      text: element.name, 
                      selected: createController.selectedCategories.contains(element), 
                      onSelected: (value) => createController.toggleSelection(element),
                    ),
                  ),                  
                ).toList()
              ),
            ),

            const SizedBox(height: EasyRSizes.spaceBtwInputFields * 2),

            Obx(
              () => EasyRImageUploader(
                width: 80,
                height: 80,
                image: createController.imageURL.value.isNotEmpty ? createController.imageURL.value : EasyRImages.defaultImage,
                imageType: createController.imageURL.value.isNotEmpty ? ImageType.network : ImageType.asset,
                onIconButtonPressed: () => createController.pickImage(),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            Obx(
              () => CheckboxMenuButton(
                value: createController.isFeatured.value,
                onChanged: (value) => createController.isFeatured.value = value ?? false, 
                child: Text(AppLocalizations.of(context)!.featured)
              ),
            ),

            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: EasyRColors.buttonPrimary),
                onPressed: () { createController.createBrand(); Get.back(); },
                child: Text(AppLocalizations.of(context)!.create),
              ),
            ),
          ],
        ),
      ),
    );
  }
}