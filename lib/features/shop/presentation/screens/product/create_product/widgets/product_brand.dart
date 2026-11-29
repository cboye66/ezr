import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/features/shop/controllers/brand/brand_controller.dart';
import 'package:easyriz/features/shop/controllers/product/create_product_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';

class ProductBrand extends StatefulWidget {
  const ProductBrand({super.key});

  @override
  State<ProductBrand> createState() => _ProductBrandState();
}

class _ProductBrandState extends State<ProductBrand> {
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (_focusNode.hasFocus) return;
    final controller = Get.find<CreateProductController>();
    final brandController = Get.find<BrandController>();
    final typed = controller.brandTextField.text.trim().toLowerCase();
    final match = brandController.allItems.firstWhereOrNull(
      (b) => b.name.toLowerCase() == typed,
    );
    if (match != null) {
      controller.selectedBrand.value = match;
      controller.brandTextField.text = match.name;
      controller.showBrandError.value = false;
    } else if (controller.selectedBrand.value == null) {
      // Typed text doesn't match any brand and nothing was selected — clear it.
      controller.brandTextField.clear();
    } else {
      // Had a valid selection before — restore the name in the field.
      controller.brandTextField.text = controller.selectedBrand.value!.name;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CreateProductController>();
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
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          Obx(
            () => brandController.isLoading.value
                ? const EasyRShimmerEffect(width: double.infinity, height: 50)
                : TypeAheadField(
                    focusNode: _focusNode,
                    hideOnSelect: true,
                    builder: (context, ctr, focusNode) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        controller.brandTextField = ctr;
                      });
                      return TextFormField(
                        focusNode: focusNode,
                        controller: ctr,
                        decoration: InputDecoration(
                          border: const OutlineInputBorder(),
                          labelText: AppLocalizations.of(context)!.nProducts('brand'),
                          suffixIcon: const Icon(Iconsax.box),
                        ),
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
                      return ListTile(
                        title: Text(suggestion.name),
                        tileColor: Colors.transparent,
                      );
                    },
                    onSelected: (suggestion) {
                      controller.selectedBrand.value = suggestion;
                      controller.brandTextField.text = suggestion.name;
                      controller.showBrandError.value = false;
                    },
                  ),
          ),
          Obx(() => controller.showBrandError.value
              ? Padding(
                  padding: const EdgeInsets.only(top: 6, left: 12),
                  child: Text(
                    AppLocalizations.of(context)!.nProducts('selectBrand'),
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontSize: 12),
                  ),
                )
              : const SizedBox.shrink()),
        ],
      ),
    );
  }
}
