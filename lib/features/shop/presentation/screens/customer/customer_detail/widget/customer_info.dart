import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../../../../../../../l10n/app_localizations.dart';

class CustomerInfo extends StatelessWidget {
  const CustomerInfo({super.key, required this.customer});
  final UserModel customer;
  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppLocalizations.of(context)!.nCustomers('details'),
              style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(
            height: EasyRSizes.spaceBtwSections,
          ),
          Row(
            children: [
              EasyRoundedImage(
                padding: 0,
                backgroundColor: EasyRColors.primaryBackground,
                image: customer.profilePicture != null
                    ? customer.profilePicture
                    : EasyRImages.user,
                imageType: customer.profilePicture != null
                    ? ImageType.network
                    : ImageType.asset,
              ),
              const SizedBox(
                width: EasyRSizes.spaceBtwSections,
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customer.fullName,
                      style: Theme.of(context).textTheme.titleLarge,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    Text(
                      customer.email,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(
            height: EasyRSizes.spaceBtwSections,
          ),
          Row(
            children: [
              SizedBox(
                  width: 120,
                  child:
                      Text(AppLocalizations.of(context)!.nProfiles('uname'))),
              const Text(':'),
              const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
              Expanded(
                  child: Text(customer.username,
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
                  child:
                      Text(AppLocalizations.of(context)!.nCustomers('phone'))),
              const Text(':'),
              const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
              Expanded(
                  child: Text(customer.phoneNumber,
                      style: Theme.of(context).textTheme.titleMedium)),
            ],
          ),
          const SizedBox(
            height: EasyRSizes.spaceBtwItems,
          ),
          Divider(),
          const SizedBox(
            height: EasyRSizes.spaceBtwItems,
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Last Order',
                        style: Theme.of(context).textTheme.titleLarge),
                    const Text('7 Days Ago, #[32de4]'),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Average Order Value',
                        style: Theme.of(context).textTheme.titleLarge),
                    Text('${SettingsController.instance.settings.value.currency} 248.23'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(
            height: EasyRSizes.spaceBtwItems,
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Registered',
                        style: Theme.of(context).textTheme.titleLarge),
                    Text(customer.formattedCreatedAt),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Email Marketing',
                        style: Theme.of(context).textTheme.titleLarge),
                    const Text('Subscribed'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
