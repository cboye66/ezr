import 'package:easyriz/common/widgets/chips/rounded_choice_chips.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/image_uploader.dart';
import 'package:easyriz/features/shop/controllers/brand/edit_brand_controller.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class EditBrandForm extends StatelessWidget {
  final BrandModel brand;

  const EditBrandForm({super.key, required this.brand});

  @override
  Widget build(BuildContext context) {
    final editController = Get.put(EditBrandController());
    editController.init(brand);  
    return EasyRoundedContainer(
      width: 500,
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Form(
        key: editController.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: EasyRSizes.sm),
            Text(AppLocalizations.of(context)!.nBrands('update'), style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: EasyRSizes.md),
            TextFormField(
              controller: editController.name,
              validator: (value) => EasyRValidator.validateEmptyText(AppLocalizations.of(context)!.name, value),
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
                children: CategoryController.instance.allItems.map((category) => 
                  Padding(
                    padding: const EdgeInsets.only(bottom: EasyRSizes.sm),
                    child: EasyRChoiceChip(
                      text: category.name, 
                      onSelected: (value) => editController.toggleSelection(category), 
                      selected: editController.selectedCategories.contains(category)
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
                  image: editController.imageURL.value.isNotEmpty ? editController.imageURL.value : EasyRImages.defaultImage,
                  imageType: editController.imageURL.value.isNotEmpty ? ImageType.network : ImageType.asset,
                  onIconButtonPressed: () => editController.pickImage(),
              ),
            ),

            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            Obx(
              () => CheckboxMenuButton(
                value: editController.isFeatured.value, 
                onChanged: (value) => editController.isFeatured.value = value ?? false, 
                child: Text(AppLocalizations.of(context)!.featured,)
              ),
            ),

            const SizedBox(height: EasyRSizes.spaceBtwInputFields * 2 ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: EasyRColors.buttonPrimary),
                onPressed: () { editController.updateBrand(brand); Get.back(); },
                child: Text(AppLocalizations.of(context)!.update,),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields * 2),
          ],
        ),
      ),
    );
  }
}