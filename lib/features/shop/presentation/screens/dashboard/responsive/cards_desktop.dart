import 'package:easyriz/features/shop/presentation/screens/dashboard/widgets/dashboard_cards.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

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
                      child: EasyRCard(
                          title: 'Sales Total',
                          subTitle: 'FCFA 366.3',
                          stats: 12.5)),
                  const SizedBox(width: EasyRSizes.spaceBtwItems),
                  Expanded(
                      child: EasyRCard(
                          title: 'Average Sales',
                          subTitle: 'FCFA 366.3',
                          stats: 12.5)),
                  const SizedBox(width: EasyRSizes.spaceBtwItems),
                  Expanded(
                      child: EasyRCard(
                          title: 'Total orders', subTitle: '45', stats: 32.0)),
                  const SizedBox(width: EasyRSizes.spaceBtwItems),
                  Expanded(
                      child: EasyRCard(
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
