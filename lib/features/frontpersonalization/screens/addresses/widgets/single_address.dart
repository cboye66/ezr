import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EasyRSingleAddress extends StatelessWidget {
  const EasyRSingleAddress({
    super.key, required this.selectedAddress,
  });

  final bool selectedAddress;

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return EasyRoundedContainer(
      padding: const EdgeInsets.all(EasyRSizes.md),
      width: double.infinity,
      showBorder: true,
      backgroundColor: selectedAddress ? EasyRColors.primary.withAlpha(50) : Colors.transparent,
      borderColor: selectedAddress ? Colors.transparent : dark ? EasyRColors.darkerGrey : EasyRColors.grey,
      margin: EdgeInsets.only(bottom: EasyRSizes.spaceBtwItems),
      child: Stack(
        children: [
          Positioned(
            right: 5,
            top: 0,
            child: Icon(
              selectedAddress ? Iconsax.tick_circle : null,
              color: selectedAddress ? Colors.transparent : dark ? EasyRColors.light : EasyRColors.dark.withAlpha(60),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Jon Faknan',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),

              const SizedBox(height: EasyRSizes.sm / 2),
              const Text('(+237) 7 4582 6954', maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: EasyRSizes.sm / 2),
              const Text('58 Sandpit, Buea Town, SW, Cameroon', softWrap: true)
            ],
          )
        ],
      )
    );
  }
}