import 'package:easyriz/features/shop/controllers/product/edit_product_controller.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductTypeWidget extends StatelessWidget {
  const ProductTypeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final editController = EditProductController.instance;
    return Obx(
      () => Row(
        children: [
          Text('Product Type', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
      
          RadioMenuButton(
            value: ProductType.single, 
            groupValue: editController.productType.value, 
            onChanged: (value) {
              editController.productType.value = value ?? ProductType.single;
            }, 
            child: const Text('Single')
          ),
          RadioMenuButton(
            value: ProductType.variable,
            groupValue: editController.productType.value,
            onChanged: (value) {
              editController.productType.value = value ?? ProductType.single;
            },
            child: const Text('Variable')
          ),
        ],
      ),
    );
  }
}