import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/controllers/product/create_product_controller.dart';
import 'package:easyriz/features/shop/controllers/product/product_attributes_controller.dart';
import 'package:easyriz/features/shop/controllers/product/product_controller.dart';
import 'package:easyriz/features/shop/controllers/product/product_variations_controller.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ProductAttributes extends StatelessWidget {
  const ProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final createProductController = CreateProductController.instance;
    final attributeController = Get.put(ProductAttributeController());
    final variationController = Get.put(ProductVariationController());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(
          () {
          return createProductController.productType.value == ProductType.single
            ? const Column(
              children: [
                Divider(color: EasyRColors.primaryBackground),
                SizedBox(height: EasyRSizes.spaceBtwSections),
              ],
            ) : const SizedBox.shrink();
          }
        ),

        Text('Add Product Attributes', style: Theme.of(context).textTheme.headlineSmall,),
        const SizedBox(height: EasyRSizes.spaceBtwItems),

        Form(
          key: attributeController.attributesFormKey,
          child: EasyRDeviceUtils.isDesktopScreen(context)
          ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildAttributeName(attributeController)
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems),

              Expanded(
                flex: 2,
                child: _buildAttributeTextField(attributeController)
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems),
              _buildAttributeButton(attributeController),
            ],
          )
          : Column(
            children: [
              _buildAttributeName(attributeController),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              _buildAttributeTextField(attributeController),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              _buildAttributeButton(attributeController),
            ],
          )
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections),

        Text('All Attributes', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: EasyRSizes.spaceBtwItems),

        EasyRoundedContainer(
          backgroundColor: EasyRColors.primaryBackground,
          child: Obx(
            () => attributeController.productAttributes.isNotEmpty 
            ? ListView.separated(
              shrinkWrap: true,
              itemCount: attributeController.productAttributes.length,
              separatorBuilder: (_, __) => const SizedBox(height: EasyRSizes.spaceBtwItems),

              itemBuilder: (_, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: EasyRColors.white,
                    borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusMd),
                  ),
                  child: ListTile(
                    title: Text(attributeController.productAttributes[index].name ?? ''),
                    subtitle: Text(attributeController.productAttributes[index].values!.map((e) => e.trim()).toString()),
                    trailing: IconButton(
                      onPressed: () => attributeController.removeAttribute(index, context), 
                      icon: const Icon(Iconsax.trash, color: EasyRColors.error),
                    ),
                  ),
                );
              },
            ) : const Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    EasyRoundedImage(width: 150, height: 80, imageType: ImageType.asset, image: EasyRImages.defaultAttributeColorsImageIcon)
                  ],
                ),
                SizedBox(height: EasyRSizes.spaceBtwItems),
                Text('There are no attributes added for this product'),
                // buildAttributesList(context),
                // buildEmptyAttributes(),
              ],
            ),
          ),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections),

        Obx(
          () => createProductController.productType.value == ProductType.variable && variationController.productVariations.isEmpty 
          ? Center(
            child: SizedBox(
              width: 200,
              child: ElevatedButton.icon(
                icon: const Icon(Iconsax.activity),
                onPressed: () => variationController.generateVariationsConfirmation(context), 
                label: const Text('Generate Variations')
              ),
            )
          ) : const SizedBox.shrink(),
        )
      ],
    );
  }
  
  TextFormField _buildAttributeName(ProductAttributeController controller) {
    return TextFormField(
      controller: controller.attributeName,
      validator: (value) => EasyRValidator.validateEmptyText('Attribute Name', value),
      decoration: const InputDecoration(labelText: 'Attribute Name', hintText: 'Colors, Sizes, Material'),
    );
  }
  
  SizedBox _buildAttributeButton(ProductAttributeController controller) {
    return SizedBox(
      width: 100,
      child: ElevatedButton.icon(
        onPressed: () => controller.addNewAttribute(), 
        label: const Text('Add'),
        icon: const Icon(Iconsax.add),
        style: ElevatedButton.styleFrom(
          foregroundColor: EasyRColors.black,
          backgroundColor: EasyRColors.secondary,
          side: const BorderSide(color: EasyRColors.secondary)
        )
      ),
    );
  }
  
  SizedBox _buildAttributeTextField(ProductAttributeController controller) {
    return SizedBox(
      height: 80,
      child: TextFormField(
        expands: true,
        maxLines: null,
        controller: controller.attributes,
        textAlign: TextAlign.start,
        keyboardType: TextInputType.multiline,
        textAlignVertical: TextAlignVertical.top,
        validator: (value) => EasyRValidator.validateEmptyText('Attributes Field', value),
        decoration: const InputDecoration(
          labelText: 'Attributes',
          hintText: "Add attributes separated by '|'. e.g Green | Linen | XL",
          alignLabelWithHint: true,
        ),
      ),
    );
  }
  
  ListView buildAttributesList(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemBuilder: (_, index) {
        return Container(
          decoration: BoxDecoration(
            color: EasyRColors.white,
            borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusLg),

          ),
          child: ListTile(
            title: const Text('Color'),
            subtitle: const Text('Green, Orange, Pink'),
            trailing: IconButton(
              onPressed: () {}, 
              icon: Icon(Iconsax.trash, color: EasyRColors.error)
            ),
          ),
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: EasyRSizes.spaceBtwItems), 
      itemCount: 3
    );
  }
  
  Column buildEmptyAttributes() {
    return const Column (
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            EasyRoundedImage(
              imageType: ImageType.asset,
              width: 150,
              height: 80,
              image: EasyRImages.defaultAttributeColorsImageIcon,
            )
          ],
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems),
        Text('There are no attributes added for this product'),
      ],
    );
  }
}