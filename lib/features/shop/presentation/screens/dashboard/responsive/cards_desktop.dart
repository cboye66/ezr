import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/features/shop/controllers/dashboard/dashboard_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/widgets/dashboard_cards.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CardsDesktopScreen extends StatelessWidget {
  const CardsDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboard = Get.put(DashboardController());
    final currency = SettingsController.instance.settings.value.currency;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Obx(() {
            final delta = dashboard.revenueDelta.value;
            final hasDelta = !delta.isNaN;
            final isPositive = hasDelta && delta >= 0;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.nDashboard('title'),
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: EasyRSizes.spaceBtwSections),
                Row(
                  children: [
                    Expanded(
                        child: EasyRCard2(
                            headingIcon: Iconsax.money_recive,
                            headingIconColor: Colors.green,
                            headingIconBgColor: Colors.green.withAlpha(20),
                            title: l10n.nDashboard('salesTotal'),
                            subTitle: '$currency ${dashboard.totalRevenue.value.toStringAsFixed(0)}',
                            stats: hasDelta ? delta : null,
                            icon: isPositive ? Iconsax.arrow_up_3 : Iconsax.arrow_down_2,
                            color: isPositive ? EasyRColors.success : Colors.red)),
                    const SizedBox(width: EasyRSizes.spaceBtwItems),
                    Expanded(
                        child: EasyRCard2(
                            headingIcon: Iconsax.chart_2,
                            headingIconColor: Colors.blue,
                            headingIconBgColor: Colors.blue.withAlpha(20),
                            title: l10n.nDashboard('averageSales'),
                            subTitle: '$currency ${dashboard.avgOrderValue.value.toStringAsFixed(0)}',
                            stats: null)),
                    const SizedBox(width: EasyRSizes.spaceBtwItems),
                    Expanded(
                        child: EasyRCard2(
                            headingIcon: Iconsax.bag_2,
                            headingIconColor: Colors.orange,
                            headingIconBgColor: Colors.orange.withAlpha(20),
                            title: l10n.nDashboard('totalOrders'),
                            subTitle: '${dashboard.orderController.allItems.length}',
                            stats: null)),
                    const SizedBox(width: EasyRSizes.spaceBtwItems),
                    Expanded(
                        child: EasyRCard2(
                            headingIcon: Iconsax.box,
                            headingIconColor: Colors.purple,
                            headingIconBgColor: Colors.purple.withAlpha(20),
                            title: l10n.nDashboard('activeProducts'),
                            subTitle: '${dashboard.activeProducts.value}',
                            stats: null)),
                  ],
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
