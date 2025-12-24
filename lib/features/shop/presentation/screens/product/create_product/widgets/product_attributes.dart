import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ProductAttributes extends StatelessWidget {
  const ProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(color: EasyRColors.primaryBackground),
        const SizedBox(height: EasyRSizes.spaceBtwSections),

        Text('Add Product Attributes', style: Theme.of(context).textTheme.headlineSmall,),
        const SizedBox(height: EasyRSizes.spaceBtwItems),

        Form(
          child: EasyRDeviceUtils.isDesktopScreen(context)
          ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildAttributeName()
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems),

              Expanded(
                flex: 2,
                child: _buildAttributeTextField()
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems),
              _buildAttributeButton(),
            ],
          )
          : Column(
            children: [
              _buildAttributeName(),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              _buildAttributeTextField(),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              _buildAttributeButton(),
            ],
          )
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections),

        Text('All Attributes', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: EasyRSizes.spaceBtwItems),

        EasyRoundedContainer(
          backgroundColor: EasyRColors.primaryBackground,
          child: Column(
            children: [
              buildAttributesList(context),
              buildEmptyAttributes(),
            ],
          ),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections),

        Center(
          child: SizedBox(
            width: 200,
            child: ElevatedButton.icon(
              icon: const Icon(Iconsax.activity),
              onPressed: () {}, 
              label: const Text('Generate Variations')
            ),
          )
        ,)
      ],
    );
  }
  
  TextFormField _buildAttributeName() {
    return TextFormField(
      validator: (value) => EasyRValidator.validateEmptyText('Attribute Name', value),
      decoration: const InputDecoration(labelText: 'Attribute Name', hintText: 'Colors, Sizes, Material'),
    );
  }
  
  SizedBox _buildAttributeButton() {
    return SizedBox(
      width: 100,
      child: ElevatedButton.icon(
        onPressed: () {}, 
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
  
  SizedBox _buildAttributeTextField() {
    return SizedBox(
      height: 80,
      child: TextFormField(
        expands: true,
        maxLines: null,
        textAlign: TextAlign.start,
        keyboardType: TextInputType.multiline,
        textAlignVertical: TextAlignVertical.top,
        validator: (value) => EasyRValidator.validateEmptyText('Attributes Field', value),
        decoration: const InputDecoration(
          labelText: 'Attributes',
          hintText: "Add attributes separated by '|'. e.g Green | Linen | XL",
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