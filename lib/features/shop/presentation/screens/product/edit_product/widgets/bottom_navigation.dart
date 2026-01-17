import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/controllers/product/edit_product_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductBottomNavigationButtons extends StatelessWidget {
  const ProductBottomNavigationButtons({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          OutlinedButton(
              onPressed: () => Get.back(),
              child: Text(AppLocalizations.of(context)!.nProducts('discard'))),
          const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
          SizedBox(
            width: 160,
            child: ElevatedButton(
                onPressed: () =>
                    EditProductController.instance.editProduct(product),
                child: Text(
                    AppLocalizations.of(context)!.nProducts('saveChanges'))),
          )
        ],
      ),
    );
  }
}
