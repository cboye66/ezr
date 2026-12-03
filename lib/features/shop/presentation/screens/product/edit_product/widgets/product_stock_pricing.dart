import 'package:easyriz/features/shop/controllers/product/edit_product_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class ProductStockAndPricing extends StatelessWidget {
  const ProductStockAndPricing({super.key});

  @override
  Widget build(BuildContext context) {
    final editController = EditProductController.instance;
    return Obx(
      () => editController.productType.value == ProductType.single
          ? Form(
              key: editController.stockPriceFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FractionallySizedBox(
                    widthFactor: 0.45,
                    child: Obx(() => DropdownButtonFormField<String>(
                      initialValue: editController.selectedCurrency.value,
                      decoration: const InputDecoration(
                        labelText: 'Currency',
                        hintText: 'Select currency',
                      ),
                      items: EasyRCurrencies.supported
                          .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) editController.selectedCurrency.value = value;
                      },
                    )),
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                  FractionallySizedBox(
                    widthFactor: 0.45,
                    child: TextFormField(
                      controller: editController.stock,
                      decoration: InputDecoration(
                          labelText:
                              AppLocalizations.of(context)!.nProducts('stock'),
                          hintText: 'Add Stock, only numbers are allowed'),
                      validator: (value) => EasyRValidator.validateEmptyText(
                          AppLocalizations.of(context)!.nProducts('stock'),
                          value),
                      keyboardType: TextInputType.number,
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.digitsOnly
                      ],
                    ),
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                  Row(
                    children: [
                      Expanded(
                          child: TextFormField(
                        controller: editController.price,
                        decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)!
                                .nProducts('price'),
                            hintText: 'Price with up to 2 decimals'),
                        validator: (value) => EasyRValidator.validateEmptyText(
                            AppLocalizations.of(context)!.nProducts('price'),
                            value),
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.allow(
                              RegExp(r'^\d+\.?\d{0,2}$'))
                        ],
                      )),
                      const SizedBox(
                        width: EasyRSizes.spaceBtwInputFields,
                      ),
                      Expanded(
                          child: TextFormField(
                        controller: editController.salePrice,
                        decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)!
                                .nProducts('salePrice'),
                            hintText: 'Price with up to 2 decimals'),
                        validator: (value) => EasyRValidator.validateEmptyText(
                            AppLocalizations.of(context)!.nProducts('salePrice'),
                            value),
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.allow(
                              RegExp(r'^\d+\.?\d{0,2}$'))
                        ],
                      )),
                    ],
                  ),
                ],
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}
