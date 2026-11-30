import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/features/shop/controllers/brand/brand_controller.dart';
import 'package:easyriz/features/shop/controllers/product/edit_product_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';

class ProductBrand extends StatelessWidget {
  const ProductBrand({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditProductController());
    final brandController = Get.put(BrandController());

    if (brandController.allItems.isEmpty) {
      brandController.fetchItems();
    }

    return EasyRoundedContainer(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppLocalizations.of(context)!.nProducts('brand'),
            style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(width: EasyRSizes.spaceBtwItems),
        Obx(
          () => brandController.isLoading.value
              ? const EasyRShimmerEffect(width: double.infinity, height: 50)
              : TypeAheadField(
                  controller: controller.brandTextField,
                  builder: (context, ctr, focusNode) {
                    return TextFormField(
                      focusNode: focusNode,
                      controller: controller.brandTextField = ctr,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText:
                              AppLocalizations.of(context)!.nProducts('brand'),
                          suffixIcon: Icon(Iconsax.box)),
                    );
                  },
                  suggestionsCallback: (pattern) {
                    return brandController.allItems
                        .where((brand) => brand.name
                            .toLowerCase()
                            .contains(pattern.toLowerCase()))
                        .toList();
                  },
                  itemBuilder: (context, suggestion) {
                    return ListTile(title: Text(suggestion.name));
                  },
                  onSelected: (suggestion) {
                    controller.selectedBrand.value = suggestion;
                    controller.brandTextField.text = suggestion.name;
                    controller.showBrandError.value = false;
                  }),
        ),
        Obx(() => controller.showBrandError.value
            ? Padding(
                padding: const EdgeInsets.only(top: 6, left: 12),
                child: Text(
                  AppLocalizations.of(context)!.nProducts('selectBrand'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error, fontSize: 12),
                ),
              )
            : const SizedBox.shrink()),
      ],
    ));
  }
}
