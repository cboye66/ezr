import 'package:easyriz/features/shop/controllers/product/create_product_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductTypeWidget extends StatelessWidget {
  const ProductTypeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final createController = CreateProductController.instance;
    return Obx(
      () => Row(
        children: [
          Text(AppLocalizations.of(context)!.nProducts('productType'),
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          RadioMenuButton(
              value: ProductType.single,
              groupValue: createController.productType.value,
              onChanged: (value) {
                createController.productType.value =
                    value ?? ProductType.single;
              },
              child: Text(AppLocalizations.of(context)!.nProducts('single'))),
          RadioMenuButton(
              value: ProductType.variable,
              groupValue: createController.productType.value,
              onChanged: (value) {
                createController.productType.value =
                    value ?? ProductType.single;
              },
              child: Text(AppLocalizations.of(context)!.nProducts('variable'))),
        ],
      ),
    );
  }
}
