import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/texts/product_price_text.dart';
import 'package:easyriz/common/widgets/texts/product_title_text.dart';
import 'package:easyriz/common/widgets/texts/section_heading.dart';
import 'package:easyriz/features/frontshop/controllers/variation_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EasyRProductAttributes extends StatelessWidget {
  const EasyRProductAttributes({super.key, required this.product});

  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    final controller = VariationController.instance;
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return Obx(
      () => Column(
        children: [
          /// -- Selected Attribute Pricing & Description
          if (controller.selectedVariation.value.id.isNotEmpty)
            EasyRoundedContainer(
              padding: const EdgeInsets.all(EasyRSizes.md),
              backgroundColor: dark ? EasyRColors.darkerGrey : EasyRColors.grey,
              child: Column(
                children: [
                      EasyRSectionHeading(
                          title: AppLocalizations.of(context)!
                              .nFrontshop('variations')),
                  /// Title, Price and Stock Status
                  Row(
                    children: [
                      // EasyRSectionHeading(
                      //     title: AppLocalizations.of(context)!
                      //         .nFrontshop('variations')),
                      const SizedBox(width: EasyRSizes.spaceBtwItems),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              EasyRProductTitleText(
                                  title:
                                      '${AppLocalizations.of(context)!.nFrontshop('price')} : ',
                                  smallSize: true),
                              const SizedBox(width: EasyRSizes.spaceBtwItems),

                              /// Actual Price
                              ///
                              if (controller.selectedVariation.value.salePrice >
                                  0)
                                Text(
                                  '${product.currency} ${controller.selectedVariation.value.price}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall!
                                      .apply(
                                          decoration:
                                              TextDecoration.lineThrough),
                                ),
                              const SizedBox(width: EasyRSizes.spaceBtwItems),

                              /// Sale Price
                              EasyRProductPriceText(
                                  currencySign: '${product.currency} ',
                                  price: controller.getVariationPrice(), isLarge: true,),
                            ],
                          ),

                          /// Stock
                          Row(
                            children: [
                              EasyRProductTitleText(
                                  title:
                                      '${AppLocalizations.of(context)!.nFrontshop('stock')} : ',
                                  smallSize: true),
                              Text(controller.variationStockStatus.value,
                                  style:
                                      Theme.of(context).textTheme.titleMedium),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),

                  /// Variation Description
                  EasyRProductTitleText(
                    title: controller.selectedVariation.value.description ?? '',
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
            children: product.productAttributes!
                .map(
                  (attribute) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EasyRSectionHeading(title: attribute.name ?? ''),
                      const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
                      Obx(
                        () => Wrap(
                            spacing: 8,
                            children: attribute.values!.map((attributeValue) {
                              final isSelected = controller
                                      .selectedAttributes[attribute.name] ==
                                  attributeValue;

                              final available = controller
                                  .getAttributesAvailabilityInVariation(
                                      product.productVariations!,
                                      attribute.name!)
                                  .contains(attributeValue);

                              return EasyRChoiceChip(
                                  text: attributeValue,
                                  attributeName: attribute.name ?? '',
                                  selected: isSelected,
                                  onSelected: available
                                      ? (selected) {
                                          if (selected && available) {
                                            controller.onAttributeSelected(
                                                product,
                                                attribute.name ?? '',
                                                attributeValue);
                                          }
                                        }
                                      : null);
                            }).toList()
                            // [
                            //   EasyRChoiceChip(
                            //       text: 'Green', selected: true, onSelected: (value) {}),
                            //   EasyRChoiceChip(
                            //       text: 'Blue', selected: false, onSelected: (value) {}),
                            //   EasyRChoiceChip(
                            //       text: 'Yellow', selected: false, onSelected: (value) {}),
                            // ],
                            ),
                      ),
                    ],
                  ),
                )
                .toList(),
          ),

          // Column(
          //   crossAxisAlignment: CrossAxisAlignment.start,
          //   children: [
          //     const EasyRSectionHeading(title: 'Size'),
          //     const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
          //     Wrap(
          //       spacing: 8,
          //       children: [
          //         EasyRChoiceChip(
          //             text: 'EU 34', selected: true, onSelected: (value) {}),
          //         EasyRChoiceChip(
          //             text: 'EU 36', selected: false, onSelected: (value) {}),
          //         EasyRChoiceChip(
          //             text: 'EU 38', selected: false, onSelected: (value) {}),
          //       ],
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }
}

class EasyRChoiceChip extends StatelessWidget {
  const EasyRChoiceChip({
    super.key,
    required this.text,
    required this.selected,
    this.attributeName = '',
    this.onSelected,
  });

  final String text;
  final bool selected;
  final String attributeName;
  final void Function(bool)? onSelected;

  static const _colorAttributeNames = {
    'color', 'colour', 'couleur', 'farbe', 'kleur', 'colore',
  };

  bool get _isColorAttribute =>
      _colorAttributeNames.contains(attributeName.trim().toLowerCase());

  @override
  Widget build(BuildContext context) {
    final isColor = _isColorAttribute && EasyRHelperFunctions.getColor(text) != null;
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
