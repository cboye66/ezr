import 'package:easyriz/features/shop/controllers/product/edit_product_controller.dart';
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
      ? Form (
        key: editController.stockPriceFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FractionallySizedBox(
              widthFactor: 0.45,
              child: TextFormField(
                controller: editController.stock,
                decoration: const InputDecoration(labelText: 'Stock', hintText: 'Add Stock, only numbers are allowed'),
                validator: (value) => EasyRValidator.validateEmptyText('Stock', value),
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
      
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: editController.price,
                    decoration: const InputDecoration(labelText: 'Price', hintText: 'Price with up to 2 decimals'),
                    validator: (value) => EasyRValidator.validateEmptyText('Price', value),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$'))],                  
                  )
                ),
                const SizedBox(width: EasyRSizes.spaceBtwInputFields,),
                Expanded(
                  child: TextFormField(
                    controller: editController.salePrice,
                    decoration: const InputDecoration(labelText: 'Discounted Price', hintText: 'Price with up to 2 decimals'),
                    validator: (value) => EasyRValidator.validateEmptyText('Price', value),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$'))],                  
                  )
                ),
      
              ],
            ),
          ],
        ),
      ) : const SizedBox.shrink(),
    );
  }
}