import 'package:easyriz/common/widgets/containers/circular_container.dart';
import 'package:easyriz/common/widgets/curved_edges/curved_edges_widget.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class EasyRPrimaryHeaderContainer extends StatelessWidget {
  const EasyRPrimaryHeaderContainer({
    super.key, required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return EasyCurvedEdge(
      child: Container(
        color: EasyRColors.primary,
        padding: const EdgeInsets.all(0),
        child: Stack(
          children: [
            const SizedBox(height: 400,),
            Positioned(
              bottom: 90,
              left: 150,
              child: EasyRCircularContainer(
                backgroundColor: EasyRColors.textWhite.withAlpha(75),
                height: 200,
                width: 200,
                radius: 200,
              )
            ),
            Positioned(
              bottom: -180,
              right: 100,
              child: EasyRCircularContainer(
                backgroundColor: EasyRColors.textWhite.withAlpha(50),
              )
            ),            
            Positioned(
              bottom: -100,
              right: -200,
              child: EasyRCircularContainer(
                backgroundColor: EasyRColors.textWhite.withAlpha(100),
              )
            ),
            child,
          ],
        ),
      ),              
    );
  }
}