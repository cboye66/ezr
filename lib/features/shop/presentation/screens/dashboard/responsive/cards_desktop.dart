import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/widgets/dashboard_cards.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class CardsDesktopScreen extends StatelessWidget {
  const CardsDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Dashboard - Desktop View',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
              // Add more dashboard widgets here
              Row(
                //crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                      child: EasyRCard2(
                          headingIcon: Iconsax.external_drive,
                          headingIconColor: Colors.green,
                          headingIconBgColor: Colors.green.withAlpha(10),                         
                          title: 'Sales Total',
                          subTitle: '${SettingsController.instance.settings.value.currency} 366.3',
                          stats: 12.5)),
                  const SizedBox(width: EasyRSizes.spaceBtwItems),
                  Expanded(
                      child: EasyRCard2(
                          headingIcon: Iconsax.external_drive,
                          headingIconColor: Colors.green,
                          headingIconBgColor: Colors.green.withAlpha(10),                           
                          title: 'Average Sales',
                          subTitle: '${SettingsController.instance.settings.value.currency} 366.3',
                          stats: 12.5)),
                  const SizedBox(width: EasyRSizes.spaceBtwItems),
                  Expanded(
                      child: EasyRCard2(
                          headingIcon: Iconsax.external_drive,
                          headingIconColor: Colors.green,
                          headingIconBgColor: Colors.green.withAlpha(10),   
                          title: 'Total orders', subTitle: '45', stats: 32.0)),
                  const SizedBox(width: EasyRSizes.spaceBtwItems),
                  Expanded(
                      child: EasyRCard2(
                          headingIcon: Iconsax.external_drive,
                          headingIconColor: Colors.green,
                          headingIconBgColor: Colors.green.withAlpha(10),   
                          title: 'Visitors', subTitle: '75,425', stats: 46.0)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
