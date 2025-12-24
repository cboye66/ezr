import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class ProductTypeWidget extends StatelessWidget {
  const ProductTypeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('Product Type', style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: EasyRSizes.spaceBtwItems),

        RadioMenuButton(
          value: ProductType.single, 
          groupValue: ProductType.single, 
          onChanged: (value) {}, 
          child: const Text('Single')
        ),
        RadioMenuButton(
          value: ProductType.variable,
          groupValue: ProductType.single,
          onChanged: (value) {},
          child: const Text('Variable')
        ),
      ],
    );
  }
}