import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/frontpersonalization/controllers/address_controller.dart';
import 'package:easyriz/features/shop/models/orders/address_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/formatters/formatter.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class EasyRSingleAddress extends StatelessWidget {
  const EasyRSingleAddress({
    super.key, required this.address, required this.onTap, this.showDeleteButton = false,
  });

  final AddressModel address;
  final VoidCallback onTap;
  final bool showDeleteButton;

  @override
  Widget build(BuildContext context) {
    final controller = AddressController.instance;
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return Obx(() {
      final selectedAddressId = controller.selectedAddress.value.id;
      final selectedAddress = selectedAddressId == address.id;
      return InkWell(
        onTap: onTap,
        child: EasyRoundedContainer(
          padding: const EdgeInsets.all(EasyRSizes.md),
          width: double.infinity,
          showBorder: true,
          backgroundColor: selectedAddress ? EasyRColors.primary.withAlpha(110) : Colors.transparent,
          borderColor: selectedAddress ? Colors.transparent : dark ? EasyRColors.darkerGrey : EasyRColors.grey,
          margin: const EdgeInsets.only(bottom: EasyRSizes.spaceBtwItems),
          child: Stack(
            children: [
              Positioned(
                right: 5,
                top: 0,
                child: IconButton(
                  icon: Icon(selectedAddress ? Iconsax.tick_circle5 : (showDeleteButton ? Iconsax.trash : null)),
                  onPressed: selectedAddress || !showDeleteButton ? (){} : () => controller.deleteAddress(address.id!),
                  color: selectedAddress ? dark ? EasyRColors.light : EasyRColors.dark: Colors.red,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(address.name!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
        
                  const SizedBox(height: EasyRSizes.sm / 2),
                  Text(EasyRFormatter.formatPhoneNumber(address.phoneNumber), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: EasyRSizes.sm / 2),
                  Text(address.toString(), softWrap: true)
                  //Text('$address.street, $address.postalCode,  $address.city, $address.state, $address.country', softWrap: true)
                ],
              )
            ],
          )
        ),
      );
   });
  }
}