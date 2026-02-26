import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';

class EasyRHomeAppBar extends StatelessWidget {
  const EasyRHomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return EasyRAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(EasyRTexts.homeAppbarTitle, style: Theme.of(context).textTheme.labelMedium!.apply(color: EasyRColors.grey)),
          Text(EasyRTexts.homeAppbarSubTitle, style: Theme.of(context).textTheme.headlineSmall!.apply(color: EasyRColors.white))
        ],
      ),
      actions: const [
        EasyRCartCounterIcon(iconColor: EasyRColors.white, counterBgColor: EasyRColors.white, counterTextColor: EasyRColors.black)
      ],
    );
  }
}