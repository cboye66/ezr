import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/image_uploader.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/state_manager.dart';

class ProductVariations extends StatelessWidget {
  const ProductVariations({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Product Variations', style: Theme.of(context).textTheme.headlineSmall),
              TextButton(onPressed: () {}, child: const Text('Remove Variations')),
            ],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          
          ListView.separated(
            itemBuilder: (_, index) {
              return _buildVariationTile();
            }, 
            separatorBuilder: (_, __) => const SizedBox(height: EasyRSizes.spaceBtwItems), 
            itemCount: 2,
            shrinkWrap: true,
          ),
          _buildNoVariationsMessage()
        ],
      ),
    );
  }
  
  ExpansionTile _buildVariationTile() {
    return ExpansionTile(
      title: Text('Color: Green'),
      backgroundColor: EasyRColors.lightGrey,
      collapsedBackgroundColor: EasyRColors.lightGrey,
      childrenPadding: const EdgeInsets.all(EasyRSizes.md),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusLg),
      ),
      children: [
        Obx(
          () => EasyRImageUploader(
            imageType: ImageType.asset,
            right: 0,
            left: null,
            image: EasyRImages.defaultImage,
            onIconButtonPressed:() {
              
            },
          )
          
        ),
        const SizedBox(height: EasyRSizes.spaceBtwInputFields),

        Row (
          children: [
            Expanded(
              child: TextFormField(
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(labelText: 'Stock', hintText: 'Add Stock, only numbers are allowed'),
              ) 
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            Expanded(
              child: TextFormField(
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.allow(r'^\d+\.?\d{0,2}$')],
                decoration: const InputDecoration(labelText: 'Price', hintText: 'Price with at most 2 decimals'),
              ) 
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            Expanded(
              child: TextFormField(
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.allow(r'^\d+\.?\d{0,2}$')],
                decoration: const InputDecoration(labelText: 'Discounted Price', hintText: 'Price with at most 2 decimals'),
              ) 
            )
          ],
        ),
        const SizedBox(height: EasyRSizes.spaceBtwInputFields),
        TextFormField(
          decoration: const InputDecoration(
            labelText: 'Description', 
            hintText: 'Add description of this variation ...'
          ),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections),
      ],
    );
  }
  _buildNoVariationsMessage() {
    return const Column (
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            EasyRoundedImage(imageType: ImageType.asset, image: EasyRImages.defaultVariationImageIcon, height: 200, width: 200,)
          ],
        ),
        SizedBox(height: EasyRSizes.spaceBtwItems),
        Text('There are no variations added for this product')
      ],
    );
  }
}