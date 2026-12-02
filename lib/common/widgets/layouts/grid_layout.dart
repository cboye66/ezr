import 'package:flutter/material.dart';
import 'package:easyriz/utils/constants/sizes.dart';

class EasyRGridLayout extends StatelessWidget {
  const EasyRGridLayout({
    super.key,
    required this.itemCount,
    this.mainAxisExtent = 312,
    this.crossAxisCount,
    required this.itemBuilder,
  });

  final int itemCount;
  final double? mainAxisExtent;
  /// Override the column count. When null, columns scale with screen width:
  /// <768px → 2, ≥768px → 3, ≥1366px → 4.
  final int? crossAxisCount;
  final Widget? Function(BuildContext, int) itemBuilder;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final columns = crossAxisCount ??
        (width >= EasyRSizes.desktopScreenSize
            ? 4
            : width >= EasyRSizes.tabletScreenSize
                ? 3
                : 2);
    return GridView.builder(
      itemCount: itemCount,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: EasyRSizes.gridViewSpacing,
        crossAxisSpacing: EasyRSizes.gridViewSpacing,
        mainAxisExtent: mainAxisExtent,
      ),
      itemBuilder: itemBuilder,
    );
  }
}
