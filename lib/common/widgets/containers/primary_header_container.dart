import 'package:easyriz/common/widgets/containers/circular_container.dart';
import 'package:easyriz/common/widgets/curved_edges/curved_edges_widget.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class EasyRPrimaryHeaderContainer extends StatelessWidget {
  const EasyRPrimaryHeaderContainer({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return EasyRCurvedEdgesWidget(
      child: Container(
        color: EasyRColors.dashboardAppbarBackground,
        padding: const EdgeInsets.only(bottom: 0),

        /// -- If [size.isFinite': is not true.in Stack] error occurred -> Read README.md file at [DESIGN ERRORS] # 1
        child: Stack(
          children: [
            /// -- Background Custom Shapes
            Positioned(
                top: -150, right: -250, child: EasyRCircularContainer(backgroundColor: EasyRColors.textWhite.withValues(alpha: 0.1))),
            Positioned(
                top: 100, right: -300, child: EasyRCircularContainer(backgroundColor: EasyRColors.textWhite.withValues(alpha: 0.1))),
            child,
          ],
        ),
      ),
    );
  }
}
