import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class ProductVisibilityWidget extends StatelessWidget {
  const ProductVisibilityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Visibility', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: EasyRSizes.spaceBtwSections,),

          Column(
            children: [
              _buildVisibilityRadioButton(ProductVisibility.published, 'Published'),
              _buildVisibilityRadioButton(ProductVisibility.hidden, 'Hidden'),
            ],
          )
        ],
      ),
    );
  }
  
  Widget _buildVisibilityRadioButton(ProductVisibility value, String label) {
    return RadioMenuButton(
      value: value, 
      groupValue: ProductVisibility.published, 
      onChanged: (selection) {}, 
      child: Text(label)
    );
  }
}