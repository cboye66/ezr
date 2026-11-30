import 'package:easyriz/common/widgets/containers/circular_container.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/icons/t_circular_icon.dart';
import 'package:easyriz/common/widgets/loaders/loader_animation.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/features/shop/controllers/dashboard/dashboard_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';


class OrderStatusPieChart extends StatefulWidget {
  const OrderStatusPieChart({super.key});

  @override
  State<OrderStatusPieChart> createState() => _OrderStatusPieChartState();
}

class _OrderStatusPieChartState extends State<OrderStatusPieChart> {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final controller = DashboardController.instance;
    final l10n = AppLocalizations.of(context)!;

    return EasyRoundedContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              EasyRCircularIcon(
                icon: Iconsax.status,
                backgroundColor: Colors.amber.withAlpha(100),
                color: Colors.amber,
                size: EasyRSizes.md,
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems),
              Text(l10n.nOrders('orderStatus'),
                  style: Theme.of(context).textTheme.headlineSmall),
            ],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwSections),

          Obx(() => controller.orderStatusData.isNotEmpty
              ? SizedBox(
                  height: 200,
                  child: PieChart(
                    PieChartData(
                      sections: controller.orderStatusData.entries.map((entry) {
                        final status = entry.key;
                        final count = entry.value;
                        final i = controller.orderStatusData.keys.toList().indexOf(entry.key);
                        final isTouched = i == touchedIndex;
                        final fontSize = isTouched ? 25.0 : 16.0;
                        final radius = isTouched ? 70.0 : 60.0;
                        const shadows = [Shadow(color: Colors.black, blurRadius: 2)];

                        return PieChartSectionData(
                          radius: radius,
                          color: EasyRHelperFunctions.getOrderStatusColor(status),
                          title: count.toString(),
                          value: count.toDouble(),
                          titleStyle: TextStyle(
                              fontSize: fontSize,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: shadows),
                        );
                      }).toList(),
                      centerSpaceRadius: 40,
                      sectionsSpace: 1.5,
                      pieTouchData: PieTouchData(
                        touchCallback: (FlTouchEvent event, pieTouchResponse) {
                          setState(() {
                            if (!event.isInterestedForInteractions ||
                                pieTouchResponse == null ||
                                pieTouchResponse.touchedSection == null) {
                              touchedIndex = -1;
                              return;
                            }
                            touchedIndex =
                                pieTouchResponse.touchedSection!.touchedSectionIndex;
                          });
                        },
                      ),
                    ),
                  ),
                )
              : const SizedBox(
                  height: 200,
                  child: Center(child: EasyRLoaderAnimation()),
                )),

          const SizedBox(height: EasyRSizes.spaceBtwSections),

          SizedBox(
            width: double.infinity,
            child: Obx(() => DataTable(
                  columns: [
                    DataColumn(label: Text(l10n.nOrders('statusColumn'))),
                    DataColumn(label: Text(l10n.nOrders('ordersColumn'))),
                    DataColumn(label: Text(l10n.nOrders('totalsColumn'))),
                  ],
                  rows: controller.orderStatusData.entries.map((entry) {
                    final OrderStatus status = entry.key;
                    final int count = entry.value;
                    final totalAmount = controller.orderStatusTotals[status] ?? 0;

                    return DataRow(cells: [
                      DataCell(Row(children: [
                        EasyRCircularContainer(
                            width: 20,
                            height: 20,
                            backgroundColor:
                                EasyRHelperFunctions.getOrderStatusColor(status)),
                        Expanded(
                            child: Text(
                                '  ${EasyRHelperFunctions.capitalize(status.name)}')),
                      ])),
                      DataCell(Text(count.toString())),
                      DataCell(Text(
                          '${SettingsController.instance.settings.value.currency} ${totalAmount.toStringAsFixed(0)}')),
                    ]);
                  }).toList(),
                )),
          ),
        ],
      ),
    );
  }
}
