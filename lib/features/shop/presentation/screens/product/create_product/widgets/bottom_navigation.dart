import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class ProductBottomNavigationButtons extends StatelessWidget {
  const ProductBottomNavigationButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          OutlinedButton(onPressed: () {}, child: const Text('Discard')),
          const SizedBox(width: EasyRSizes.spaceBtwItems / 2),

          SizedBox(
            width: 160, 
            child: ElevatedButton(
              onPressed: (){}, 
              child: const Text('Save Changes')
            ),
          )
        ],
      ),
    );
  }
}