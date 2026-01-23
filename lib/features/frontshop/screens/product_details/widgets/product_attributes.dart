import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/texts/product_price_text.dart';
import 'package:easyriz/common/widgets/texts/product_title_text.dart';
import 'package:easyriz/common/widgets/texts/section_heading.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class EasyRProductAttributes extends StatelessWidget {
  const EasyRProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        /// -- Selected Attribute Pricing & Description
        EasyRoundedContainer(
          padding: const EdgeInsets.all(EasyRSizes.md),
          backgroundColor: dark ? EasyRColors.darkerGrey : EasyRColors.grey,
          child: Column(
            children: [
              /// Title, Price and Stock Status
              Row(
                children: [
                  const EasyRSectionHeading(
                      title: 'Variation'),
                  const SizedBox(width: EasyRSizes.spaceBtwItems),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const EasyRProductTitleText(title: 'Price : ', smallSize: true),
                          const SizedBox(width: EasyRSizes.spaceBtwItems),
                          /// Actual Price
                          Text(
                            '\$250',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall!
                                .apply(decoration: TextDecoration.lineThrough),
                          ),
                          const SizedBox(width: EasyRSizes.spaceBtwItems),

                          /// Sale Price
                          const EasyRProductPriceText(price: '175'),
                        ],
                      ),

                      /// Stock
                      Row(
                        children: [
                          const EasyRProductTitleText(
                              title: 'Stock : ', smallSize: true),
                          Text('In Stock',
                              style: Theme.of(context).textTheme.titleMedium),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              /// Variation Description
              const EasyRProductTitleText(
                title:
                    'This is the description of the Product and it can go upto max 4 lines.',
                smallSize: true,
                maxLines: 4,
              ),
            ],
          ),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems),

        /// -- Attributes
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const EasyRSectionHeading(title: 'Colors'),
            const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
            Wrap(
              spacing: 8,
              children: [
                EasyRChoiceChip(
                    text: 'Green', selected: true, onSelected: (value) {}),
                EasyRChoiceChip(
                    text: 'Blue', selected: false, onSelected: (value) {}),
                EasyRChoiceChip(
                    text: 'Yellow', selected: false, onSelected: (value) {}),
              ],
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const EasyRSectionHeading(title: 'Size'),
            const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
            Wrap(
              spacing: 8,
              children: [
                EasyRChoiceChip(
                    text: 'EU 34', selected: true, onSelected: (value) {}),
                EasyRChoiceChip(
                    text: 'EU 36', selected: false, onSelected: (value) {}),
                EasyRChoiceChip(
                    text: 'EU 38', selected: false, onSelected: (value) {}),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class EasyRChoiceChip extends StatelessWidget {
  const EasyRChoiceChip({
    super.key,
    required this.text,
    required this.selected,
    this.onSelected,
  });

  final String text;
  final bool selected;
  final void Function(bool)? onSelected;

  @override
  Widget build(BuildContext context) {
    final isColor = EasyRHelperFunctions.getColor(text) != null;
    return Theme(
      data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
      child: ChoiceChip(
        label: isColor ? const SizedBox() : Text(text),
        selected: selected,
        onSelected: onSelected,
        labelStyle: TextStyle(color: selected ? EasyRColors.white : null),
        avatar: isColor
            ? EasyRoundedContainer(
                width: 50,
                height: 50,
                backgroundColor: EasyRHelperFunctions.getColor(text)!)
            : null,
        shape: isColor ? const CircleBorder() : null,
        labelPadding: isColor ? const EdgeInsets.all(0) : null,
        padding: isColor ? const EdgeInsets.all(0) : null,
        backgroundColor: isColor ? EasyRHelperFunctions.getColor(text)! : null,
      ),
    );
  }
}
