import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/image_uploader.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EditCategoryForm extends StatelessWidget {
  const EditCategoryForm({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      width: 500,
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: EasyRSizes.sm),
            Text('Update Category',
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: EasyRSizes.spaceBtwSections),
            TextFormField(
              validator: (value) =>
                  EasyRValidator.validateEmptyText('Name', value),
              decoration: const InputDecoration(
                labelText: 'Category Name',
                prefixIcon: Icon(Iconsax.category),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            DropdownButtonFormField(
                decoration: const InputDecoration(
                  hintText: 'Parent Category',
                  labelText: 'Parent Category',
                  prefixIcon: Icon(Iconsax.bezier),
                ),
                onChanged: (newValue) {},
                items: const [
                  DropdownMenuItem(
                      value: 'none',
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [Text('None')],
                      )),
                  DropdownMenuItem(
                      value: 'electronics',
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [Text('Electronics')],
                      )),
                  DropdownMenuItem(
                      value: 'fashion',
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [Text('Fashion')],
                      )),
                ]),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            EasyRImageUploader(
              width: 80,
              height: 80,
              image: EasyRImages.defaultImage,
              imageType: ImageType.asset,
              onIconButtonPressed: () {},
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            CheckboxMenuButton(value: true, onChanged: (value) {}, child: const Text('Featured')),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Update Category')),
            ),
          ],
        ),
      ),
    );
  }
}
