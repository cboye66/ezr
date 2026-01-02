import 'package:easyriz/common/widgets/chips/rounded_choice_chips.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/image_uploader.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EditBrandForm extends StatelessWidget {
  final BrandModel brand;

  const EditBrandForm({super.key, required this.brand});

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
            Text('Update Brand', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: EasyRSizes.md),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Brand Name',
                prefixIcon: Icon(Iconsax.box)
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            Text('Select Categories', style: Theme.of(context).textTheme.titleMedium),

            const SizedBox(height: EasyRSizes.spaceBtwInputFields / 2),

            Wrap(
              spacing: EasyRSizes.sm,
              runSpacing: EasyRSizes.sm,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: EasyRSizes.sm),
                  child: EasyRChoiceChip(text: 'Shoes', selected: true, onSelected: (value) {}),
                ),  
                Padding(
                  padding: const EdgeInsets.only(bottom: EasyRSizes.sm),
                  child: EasyRChoiceChip(text: 'Track Suits', selected: false, onSelected: (value) {}),
                ),             
              ],
            ),

            const SizedBox(height: EasyRSizes.spaceBtwInputFields * 2),

            EasyRImageUploader(
              width: 80,
              height: 80,
              image: EasyRImages.defaultImage, 
              imageType: ImageType.asset,
              onIconButtonPressed: () {},
            ),

            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            CheckboxMenuButton(value: true, onChanged: (value) {}, child: const Text('Featured')),

            const SizedBox(height: EasyRSizes.spaceBtwInputFields * 2 ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: EasyRColors.buttonPrimary),
                onPressed: () {},
                child: const Text('Update'),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields * 2),
          ],
        ),
      ),
    );
  }
}