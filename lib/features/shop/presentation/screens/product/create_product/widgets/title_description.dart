import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/controllers/product/create_product_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductTitleAndDescription extends StatelessWidget {
  const ProductTitleAndDescription({super.key});

  @override
  Widget build(BuildContext context) {
    final createController = Get.put(CreateProductController());
    return EasyRoundedContainer(
        child: Form(
            key: createController.titleDescriptionFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    AppLocalizations.of(context)!.nProducts('basicInformation'),
                    style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(
                  height: EasyRSizes.spaceBtwItems,
                ),
                TextFormField(
                  controller: createController.title,
                  validator: (value) => EasyRValidator.validateEmptyText(
                      AppLocalizations.of(context)!.nProducts('productTitle'),
                      value),
                  decoration: InputDecoration(
                      labelText: AppLocalizations.of(context)!
                          .nProducts('productTitle')),
                ),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                SizedBox(
                    height: 300,
                    child: TextFormField(
                      expands: true,
                      maxLines: null,
                      textAlign: TextAlign.start,
                      controller: createController.description,
                      keyboardType: TextInputType.multiline,
                      textAlignVertical: TextAlignVertical.top,
                      validator: (value) => EasyRValidator.validateEmptyText(
                          AppLocalizations.of(context)!
                              .nProducts('productDescription'),
                          value),
                      decoration: InputDecoration(
                        alignLabelWithHint: true,
                        labelText: AppLocalizations.of(context)!
                            .nProducts('productDescription'),
                        hintText: AppLocalizations.of(context)!
                            .nProducts('addProductDescription'),
                      ),
                    ))
              ],
            )));
  }
}
