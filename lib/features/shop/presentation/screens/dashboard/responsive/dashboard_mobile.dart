import 'package:easyriz/features/shop/controllers/dashboard/dashboard_controller.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/widgets/dashboard_cards.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/widgets/order_status.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/widgets/recent_orders.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/widgets/weekly_sales.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class DashboardMobileScreen extends StatelessWidget {
  const DashboardMobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.nDashboard('title'),
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: EasyRSizes.spaceBtwSections),

            // Dashboard Cards
            Obx(() {
              if (controller.isLoading.value) {
                return Column(
                  children: [
                    EasyRCard(
                      title: AppLocalizations.of(context)!
                          .nDashboard('salesTotal'),
                      subTitle: '${SettingsController.instance.settings.value.currency} 0.00',
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    EasyRCard(
                      title: AppLocalizations.of(context)!
                          .nDashboard('averageSales'),
                      subTitle: '${SettingsController.instance.settings.value.currency} 0.00',
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    EasyRCard(                      
                      title: AppLocalizations.of(context)!
                          .nDashboard('totalOrders'),
                      subTitle: '0',
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    EasyRCard(                     
                      title:
                          AppLocalizations.of(context)!.nDashboard('visitors'),
                      subTitle: '0',
                    ),
                  ],
                );
              }

              final totalSales = controller.orderController.allItems
                  .fold(0.0, (sum, order) => sum + order.totalAmount);

              final avgSales = controller.orderController.allItems.isEmpty
                  ? 0.0
                  : totalSales / controller.orderController.allItems.length;

              final visitors =
                  (controller.orderController.allItems.length * 3.5).round();

              return Column(
                children: [
                  EasyRCard(
                    title:
                        AppLocalizations.of(context)!.nDashboard('salesTotal'),
                    subTitle: '${SettingsController.instance.settings.value.currency} ${totalSales.toStringAsFixed(2)}',
                    stats: 12.5,
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  EasyRCard(  
                    title: AppLocalizations.of(context)!
                        .nDashboard('averageSales'),
                    subTitle: '${SettingsController.instance.settings.value.currency} ${avgSales.toStringAsFixed(2)}',
                    stats: 12.5,
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  EasyRCard(                  
                    title:
                        AppLocalizations.of(context)!.nDashboard('totalOrders'),
                    subTitle:
                        controller.orderController.allItems.length.toString(),
                    stats: 24.0,
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  EasyRCard(                 
                    title: AppLocalizations.of(context)!.nDashboard('visitors'),
                    subTitle: visitors.toString(),
                    stats: 2.0,
                  ),
                ],
              );
            }),

            const SizedBox(height: EasyRSizes.spaceBtwSections),
            const DashboardWeeklySalesGraph(),
            const SizedBox(height: EasyRSizes.spaceBtwSections),
            const OrderStatusPieChart(),
            const SizedBox(height: EasyRSizes.spaceBtwSections),
            const DashboardRecentOrders()
          ],
        ),
      ),
    );
  }
}


class DashboardMobileScreen2 extends StatelessWidget {
  const DashboardMobileScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.nDashboard('title'),
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: EasyRSizes.spaceBtwSections),

            // Dashboard Cards
            Obx(() {
              if (controller.isLoadingD.value) {
                return Column(
                  children: [
                    EasyRCard2(
                      headingIcon: Iconsax.note,
                      headingIconColor: Colors.blue,
                      headingIconBgColor: Colors.blue.withAlpha(10),
                      title: AppLocalizations.of(context)!
                          .nDashboard('salesTotal'),
                      subTitle: '${SettingsController.instance.settings.value.currency} 0.00',
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    EasyRCard2(
                      headingIcon: Iconsax.external_drive,
                      headingIconColor: Colors.green,
                      headingIconBgColor: Colors.green.withAlpha(10), 
                      title: AppLocalizations.of(context)!
                          .nDashboard('averageSales'),
                      subTitle: '${SettingsController.instance.settings.value.currency} 0.00',
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    EasyRCard2(
                      headingIcon: Iconsax.box,
                      headingIconColor: Colors.deepPurple,
                      headingIconBgColor: Colors.deepPurple.withAlpha(10),                       
                      title: AppLocalizations.of(context)!
                          .nDashboard('totalOrders'),
                      subTitle: '0',
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    EasyRCard2(
                      headingIcon: Iconsax.user,
                      headingIconColor: Colors.deepOrange,
                      headingIconBgColor: Colors.deepOrange.withAlpha(10),                       
                      title:
                          AppLocalizations.of(context)!.nDashboard('visitors'),
                      subTitle: '0',
                    ),
                  ],
                );
              }

              final totalSales = controller.orderController.allItems
                  .fold(0.0, (sum, order) => sum + order.totalAmount);

              final avgSales = controller.orderController.allItems.isEmpty
                  ? 0.0
                  : totalSales / controller.orderController.allItems.length;

              final visitors =
                  (controller.orderController.allItems.length * 3.5).round();

              return Column(
                children: [
                  EasyRCard2(
                    headingIcon: Iconsax.note,
                    headingIconColor: Colors.blue,
                    headingIconBgColor: Colors.blue.withAlpha(10),
                    title:
                        AppLocalizations.of(context)!.nDashboard('salesTotal'),
                    subTitle: '${SettingsController.instance.settings.value.currency} ${totalSales.toStringAsFixed(2)}',
                    stats: 12.5,
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  EasyRCard2(
                    headingIcon: Iconsax.external_drive,
                    headingIconColor: Colors.green,
                    headingIconBgColor: Colors.green.withAlpha(10),   
                    title: AppLocalizations.of(context)!
                        .nDashboard('averageSales'),
                    subTitle: '${SettingsController.instance.settings.value.currency} ${avgSales.toStringAsFixed(2)}',
                    stats: 12.5,
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  EasyRCard2(
                    headingIcon: Iconsax.box,
                    headingIconColor: Colors.deepPurple,
                    headingIconBgColor: Colors.deepPurple.withAlpha(10),                    
                    title:
                        AppLocalizations.of(context)!.nDashboard('totalOrders'),
                    subTitle:
                        controller.orderController.allItems.length.toString(),
                    stats: 24.0,
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  EasyRCard2(
                    headingIcon: Iconsax.user,
                    headingIconColor: Colors.deepOrange,
                    headingIconBgColor: Colors.deepOrange.withAlpha(10),                     
                    title: AppLocalizations.of(context)!.nDashboard('visitors'),
                    subTitle: visitors.toString(),
                    stats: 2.0,
                  ),
                ],
              );
            }),

            const SizedBox(height: EasyRSizes.spaceBtwSections),
            const DashboardWeeklySalesGraph(),
            const SizedBox(height: EasyRSizes.spaceBtwSections),
            const OrderStatusPieChart(),
            const SizedBox(height: EasyRSizes.spaceBtwSections),
            const DashboardRecentOrders()
          ],
        ),
      ),
    );
  }
}
