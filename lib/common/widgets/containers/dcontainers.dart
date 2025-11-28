import 'package:flutter/widgets.dart';
import 'package:easyriz/common/theme/color_palette.dart';


class DContainers extends StatelessWidget {
  const DContainers({super.key, required this.childGet, this.colorA = ColorPalette.gradient1, this.height = 450});

  final Widget childGet;
  final Color colorA;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
          colorA,
          ColorPalette.gradient2,
          ],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight
        ),
        borderRadius: BorderRadius.circular(10)
      ),
      height: height,
      width: double.infinity,
      child: Center(child: childGet)
    );
  }
}