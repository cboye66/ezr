import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../icons/t_circular_icon.dart';

class EasyRProductQuantityWithRemoveButton extends StatelessWidget {
  const EasyRProductQuantityWithRemoveButton({
    super.key, required this.quantity, this.add, this.remove,
  });

  final int quantity;
  final VoidCallback? add, remove;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        EasyRCircularIcon(
          icon: Icons.remove,
          width: 32,
          height: 32,
          size: EasyRSizes.md,
          color:
              EasyRHelperFunctions.isDarkMode(context)
                  ? EasyRColors.primary
                  : EasyRColors.darkerGrey,
          backgroundColor:
              EasyRHelperFunctions.isDarkMode(context)
                  ? EasyRColors.grey
                  : EasyRColors.darkGrey,
          onPressed: remove,
        ),
        const SizedBox(width: EasyRSizes.spaceBtwItems),
        Text(quantity.toString(),
            style: Theme.of(context)
                .textTheme
                .titleMedium),
        const SizedBox(width: EasyRSizes.spaceBtwItems),
        EasyRCircularIcon(
          icon: Icons.add,
          width: 32,
          height: 32,
          size: EasyRSizes.md,
          color: EasyRColors.white,
          backgroundColor: EasyRColors.primary,
          onPressed: add,
        ),
      ],
    );
  }
}
