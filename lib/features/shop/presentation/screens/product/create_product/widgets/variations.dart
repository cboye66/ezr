import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/image_uploader.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/controllers/product/create_product_controller.dart';
import 'package:easyriz/features/shop/controllers/product/product_images_controller.dart';
import 'package:easyriz/features/shop/controllers/product/product_variations_controller.dart';
import 'package:easyriz/features/shop/models/products/product_variation_model.dart';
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
    final variationController = ProductVariationController.instance;
    return Obx(
      () => CreateProductController.instance.productType.value == ProductType.variable
      ? EasyRoundedContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Product Variations', style: Theme.of(context).textTheme.headlineSmall),
                TextButton(
                  onPressed: () => variationController.removeVariations(context), 
                  child: const Text('Remove Variations')
                ),
              ],
            ),
            const SizedBox(height: EasyRSizes.spaceBtwItems),
            if(variationController.productVariations.isNotEmpty)
              ListView.separated(
                itemCount: variationController.productVariations.length,
                itemBuilder: (_, index) {
                  final variation = variationController.productVariations[index];
                  return _buildVariationTile(context, index, variation, variationController);
                }, 
                separatorBuilder: (_, __) => const SizedBox(height: EasyRSizes.spaceBtwItems), 
                shrinkWrap: true,
              )
            else
              _buildNoVariationsMessage(),
          ],
        ),
      ) : const SizedBox.shrink(),
    );
  }
  
  ExpansionTile _buildVariationTile(BuildContext context, int index, ProductVariationModel variation, ProductVariationController variationController) {
    return ExpansionTile(
      backgroundColor: EasyRColors.lightGrey,
      maintainState: true,
      collapsedBackgroundColor: EasyRColors.lightGrey,
      childrenPadding: const EdgeInsets.all(EasyRSizes.md),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusLg),
      ),
      title: Text(variation.attributeValues.entries.map((e) => '${e.key}: ${e.value}').join(', ')),
      children: [
        Obx(
          () => EasyRImageUploader(
            imageType: variation.image.value.isNotEmpty ? ImageType.network : ImageType.asset,
            right: 0,
            left: null,
            image: variation.image.value.isNotEmpty ? variation.image.value : EasyRImages.defaultImage,
            onIconButtonPressed: () => ProductImagesController.instance.selectVariationImage(variation), 
          )
          
        ),
        const SizedBox(height: EasyRSizes.spaceBtwInputFields),

        Row (
          children: [
            Expanded(
              child: TextFormField(
                onChanged: (value) => variation.stock = int.parse(value),
                controller: variationController.stockControllersList[index][variation],
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(labelText: 'Stock', hintText: 'Add Stock, only numbers are allowed'),
              ) 
            ),
            const SizedBox(width: EasyRSizes.spaceBtwInputFields),
            Expanded(
              child: TextFormField(
                onChanged: (value) => variation.price = double.parse(value),
                controller: variationController.priceControllersList[index][variation],
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$'))],
                decoration: const InputDecoration(labelText: 'Price', hintText: 'Price with at most 2 decimals'),
              ) 
            ),
            const SizedBox(width: EasyRSizes.spaceBtwInputFields),
            Expanded(
              child: TextFormField(
                onChanged: (value) => variation.salePrice = double.parse(value),
                controller: variationController.salePriceControllersList[index][variation],
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$'))],
                decoration: const InputDecoration(labelText: 'Discounted Price', hintText: 'Price with at most 2 decimals'),
              ) 
            )
          ],
        ),
        const SizedBox(height: EasyRSizes.spaceBtwInputFields),
        TextFormField(
          onChanged: (value) => variation.description = value,
          controller: variationController.descriptionControllersList[index][variation],          
          decoration: const InputDecoration(
            labelText: 'Description', 
            hintText: 'Add description of this variation ...'
          ),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections),
      ],
    );
  }
  Widget _buildNoVariationsMessage() {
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