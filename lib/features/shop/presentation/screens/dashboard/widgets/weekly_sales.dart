import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/icons/t_circular_icon.dart';
import 'package:easyriz/common/widgets/loaders/loader_animation.dart';
import 'package:easyriz/features/shop/controllers/dashboard/dashboard_controller.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class DashboardWeeklySalesGraph2 extends StatelessWidget {
  const DashboardWeeklySalesGraph2({
    super.key
  });

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.put(DashboardController());
    return EasyRoundedContainer(
      showBorder: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, 
        children: [
          Row(
            children: [
              EasyRCircularIcon(
                icon: Iconsax.graph,
                backgroundColor: Colors.brown.withAlpha(100),
                color: Colors.brown,
                size: EasyRSizes.md
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems),
              Text('Weekly Sales', style: Theme.of(context).textTheme.headlineSmall),
            ],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          Obx(
            
            () { 
              final catweek = controller.weeklySales.length;
              final catload = controller.isLoadingD.value.toString();
              return !controller.isLoadingD.value ? SizedBox(
              height: 220,
              child: BarChart(
                BarChartData(
                  titlesData: buildFlTitlesData2(controller.weeklySales),
                  borderData: FlBorderData(show: false, border: const Border(top: BorderSide.none, right: BorderSide.none)),
                  gridData: const FlGridData(
                    show: true,
                    drawHorizontalLine: true,
                    drawVerticalLine: true,
                    horizontalInterval: 200,
                  ),
                  barGroups: controller.weeklySales.asMap().entries.map((entry) => BarChartGroupData(
                    x: entry.key,
                    barRods: [
                      BarChartRodData(
                        width: 30,
                        toY: double.parse(entry.value.toStringAsFixed(0)),
                        color: EasyRColors.primary,
                        borderRadius: BorderRadius.circular(EasyRSizes.sm),
                        gradient: const LinearGradient(
                          colors: [
                            EasyRColors.darkGrey,
                            EasyRColors.primary
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      )
                    ],
                    showingTooltipIndicators: [0],
                    )
                  ).toList(),
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 600,
                  groupsSpace: EasyRSizes.spaceBtwItems,
                  barTouchData: BarTouchData(
                    //enabled: true,
                    touchTooltipData: BarTouchTooltipData(getTooltipColor: (_) => Colors.transparent),
                    touchCallback: EasyRDeviceUtils.isDesktopScreen(context) ? (barTouchEvent, barTouchResponse) {} : null,
                  )
                )
              ),
            ) : const SizedBox(height: 400, child: Row(mainAxisAlignment: MainAxisAlignment.center, children:[EasyRLoaderAnimation()]));
          })
        ],
      ),
    );
  }
}

//buildFlTitlesData() {}

FlTitlesData buildFlTitlesData2(List<double> weeklySales) {
  double maxOrder = weeklySales.isEmpty ? 200 : weeklySales.reduce((a, b) => a > b ? a : b).toDouble();
  double stepHeight = (maxOrder / 10).ceilToDouble();
  return FlTitlesData(
    show: true,
    bottomTitles: AxisTitles (
      sideTitles: SideTitles(
        showTitles: true,
        getTitlesWidget: (value, meta) {
 
          final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

          final index = value.toInt() % days.length;

          final day = days[index];

          return SideTitleWidget(meta: meta, space: 0, child: Text(day));
          // return SideTitleWidget(
          //   meta: TitleMeta(
          //     min: meta.min, 
          //     max: meta.max, 
          //     parentAxisSize: meta.parentAxisSize, 
          //     axisPosition: meta.axisPosition, 
          //     appliedInterval: meta.appliedInterval, 
          //     sideTitles: meta.sideTitles, 
          //     formattedValue: meta.formattedValue, 
          //     axisSide: AxisSide.bottom, 
          //     rotationQuarterTurns: meta.rotationQuarterTurns
          //   ), 
          //   child: Text(day)
          // );
        }
      ),
    ),
    leftTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        interval: stepHeight <= 0 ? 50 : stepHeight,
        reservedSize: 50,      
      )
    ),
    rightTitles: const AxisTitles( sideTitles: SideTitles(showTitles: false)),
    topTitles: const AxisTitles( sideTitles: SideTitles(showTitles: false)),
  );
}


class DashboardWeeklySalesGraph extends StatelessWidget {
  const DashboardWeeklySalesGraph({
    super.key
  });

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.put(DashboardController());
    return EasyRoundedContainer(
      showBorder: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, 
        children: [
          // Row(
          //   children: [
          //     EasyRCircularIcon(
          //       icon: Iconsax.graph,
          //       backgroundColor: Colors.brown.withAlpha(100),
          //       color: Colors.brown,
          //       size: EasyRSizes.md
          //     ),
          //     const SizedBox(width: EasyRSizes.spaceBtwItems),
          //     Text('Weekly Sales', style: Theme.of(context).textTheme.headlineSmall),
          //   ],
          // ),
          Text('Weekly Sales', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          SizedBox(
            height: 360,
            child: BarChart(
              BarChartData(
                titlesData: buildFlTitlesData(controller.weeklySales),
                borderData: FlBorderData(show: false, border: const Border(top: BorderSide.none, right: BorderSide.none)),
                gridData: const FlGridData(
                  show: true,
                  drawHorizontalLine: true,
                  drawVerticalLine: true,
                  horizontalInterval: 200,
                ),
                barGroups: controller.weeklySales.asMap().entries.map((entry) => BarChartGroupData(
                  x: entry.key,
                  barRods: [
                    BarChartRodData(
                      width: 30,
                      toY: double.parse(entry.value.toStringAsFixed(0)),
                      color: EasyRColors.primary,
                      borderRadius: BorderRadius.circular(EasyRSizes.sm),
                      gradient: const LinearGradient(
                        colors: [
                          EasyRColors.darkGrey,
                          EasyRColors.primary
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    )
                  ],
                  showingTooltipIndicators: [0],
                  )
                ).toList(),
                alignment: BarChartAlignment.spaceAround,
                maxY: (controller.weeklySales.isEmpty ? 1200 : controller.weeklySales.reduce((a, b) => a > b ? a : b) * 1.1).toDouble(),
                groupsSpace: EasyRSizes.spaceBtwItems,
                barTouchData: BarTouchData(
                  //enabled: true,
                  touchTooltipData: BarTouchTooltipData(getTooltipColor: (_) => Colors.transparent),
                  touchCallback: EasyRDeviceUtils.isDesktopScreen(context) ? (barTouchEvent, barTouchResponse) {} : null,
                )
              )
            ),
          )
        ],
      ),
    );
  }
}

//buildFlTitlesData() {}

FlTitlesData buildFlTitlesData(List<double> weeklySales) {
  double maxOrder = weeklySales.isEmpty ? 1200 : weeklySales.reduce((a, b) => a > b ? a : b).toDouble();
  double minOrder = weeklySales.isEmpty ? 0 : weeklySales.reduce((a, b) => a < b ? a : b).toDouble();
  double stepHeight = ((maxOrder - minOrder) / 12).ceilToDouble();
  return FlTitlesData(
    show: true,
    bottomTitles: AxisTitles (
      sideTitles: SideTitles(
        showTitles: true,
        getTitlesWidget: (value, meta) {
 
          final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

          final index = value.toInt() % days.length;

          final day = days[index];

          //return SideTitleWidget(meta: meta, space: 0, child: Text(day));
          return SideTitleWidget(
            meta: TitleMeta(
              min: meta.min, 
              max: meta.max, 
              parentAxisSize: meta.parentAxisSize, 
              axisPosition: meta.axisPosition, 
              appliedInterval: meta.appliedInterval, 
              sideTitles: meta.sideTitles, 
              formattedValue: meta.formattedValue, 
              axisSide: AxisSide.bottom, 
              rotationQuarterTurns: meta.rotationQuarterTurns
            ), 
            child: Text(day)
          );
        }
      ),
    ),
    leftTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        interval: stepHeight <= 0 ? 500 : stepHeight,
        reservedSize: 50,      
      )
    ),
    rightTitles: const AxisTitles( sideTitles: SideTitles(showTitles: false)),
    topTitles: const AxisTitles( sideTitles: SideTitles(showTitles: false)),
  );
}