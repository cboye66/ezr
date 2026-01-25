import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../containers/rounded_container.dart';

class EasyRCouponCode extends StatelessWidget {
  const EasyRCouponCode({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return EasyRoundedContainer(
      showBorder: true,
      backgroundColor: dark ? EasyRColors.dark : EasyRColors.light,
      padding: const EdgeInsets.only(
        top: EasyRSizes.sm,
        bottom: EasyRSizes.sm,
        left: EasyRSizes.md,
        right: EasyRSizes.sm,
      ),
      child: Row(
        children: [
          Flexible(
            child: TextFormField(
              decoration: const InputDecoration(
                hintText: 'Have a promo code? Enter it here',
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),
            ),
          ),
          SizedBox(
            width: 80,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor: dark ? EasyRColors.white.withOpacity(0.5) : EasyRColors.dark.withOpacity(0.5),
                backgroundColor: Colors.grey.withOpacity(0.2),
                side: BorderSide(color: Colors.grey.withOpacity(0.1)),
              ),
              onPressed: () {},
              child: const Text('Apply'),
            ),
          )
        ],
      ),
    );
  }
}
