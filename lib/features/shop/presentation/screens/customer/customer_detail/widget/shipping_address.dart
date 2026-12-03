import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/loaders/loader_animation.dart';
import 'package:easyriz/features/shop/controllers/user/user_detail_controller.dart';
import 'package:easyriz/features/shop/models/orders/address_model.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../l10n/app_localizations.dart';

class ShippingAddress extends StatelessWidget {
  const ShippingAddress({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CustomerDetailController.instance;
    controller.getCustomerAddresses();
    return Obx(() {
      if (controller.addressesLoading.value) {
        return const EasyRLoaderAnimation();
      }

      AddressModel selectedAddress = AddressModel.empty();

      if (controller.customer.value.addresses != null) {
        if (controller.customer.value.addresses!.isNotEmpty) {
          selectedAddress = controller.customer.value.addresses!
              .where((element) => element.selectedAddress)
              .single;
        }
      }

      return EasyRoundedContainer(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppLocalizations.of(context)!.nCustomers('shipping'),
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(
              height: EasyRSizes.spaceBtwItems,
            ),
            Row(
              children: [
                SizedBox(
                    width: 120,
                    child: Text(AppLocalizations.of(context)!.name)),
                const Text(':'),
                const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
                Expanded(
                    child: Text(selectedAddress.name ?? '',
                        style: Theme.of(context).textTheme.titleMedium)),
              ],
            ),
            const SizedBox(
              height: EasyRSizes.spaceBtwItems,
            ),
            Row(
              children: [
                SizedBox(width: 120, child: Text(AppLocalizations.of(context)!.nCustomers('country'))),
                const Text(':'),
                const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
                Expanded(
                    child: Text(selectedAddress.country,
                        style: Theme.of(context).textTheme.titleMedium)),
              ],
            ),
            const SizedBox(
              height: EasyRSizes.spaceBtwItems,
            ),
            Row(
              children: [
                SizedBox(
                    width: 120,
                    child: Text(
                        AppLocalizations.of(context)!.nCustomers('phone'))),
                const Text(':'),
                const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
                Expanded(
                    child: Text(selectedAddress.phoneNumber,
                        style: Theme.of(context).textTheme.titleMedium)),
              ],
            ),
            const SizedBox(
              height: EasyRSizes.spaceBtwItems,
            ),
            Row(
              children: [
                SizedBox(
                    width: 120,
                    child: Text(
                        AppLocalizations.of(context)!.nCustomers('address'))),
                const Text(':'),
                const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
                Expanded(
                    child: Text(
                        selectedAddress.id ?? selectedAddress.toString(),
                        style: Theme.of(context).textTheme.titleMedium)),
              ],
            ),
          ],
        ),
      );
    });
  }
}
