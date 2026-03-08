import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/controllers/dashboard/dashboard_controller.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
          Text('Weekly Sales', style: Theme.of(context).textTheme.headlineSmall),
          SizedBox(height: EasyRSizes.spaceBtwSections),
          SizedBox(
            height: 220,
            child: BarChart(
              BarChartData(
                titlesData: buildFlTitlesData(),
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
                      gradient:  LinearGradient(
                        colors: const [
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
          )
        ],
      ),
    );
  }
}

//buildFlTitlesData() {}

FlTitlesData buildFlTitlesData() {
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
    leftTitles: const AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        interval: 200,
        reservedSize: 50,      
      )
    ),
    rightTitles: const AxisTitles( sideTitles: SideTitles(showTitles: false)),
    topTitles: const AxisTitles( sideTitles: SideTitles(showTitles: false)),
  );
}