import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

/// Centres and constrains [child] to [maxWidth] on tablet/desktop screens.
/// On mobile (< tabletScreenSize) the child is returned unchanged.
class EasyRWideScreenWrapper extends StatelessWidget {
  const EasyRWideScreenWrapper({
    super.key,
    required this.child,
    this.maxWidth = 760.0,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).size.width < EasyRSizes.tabletScreenSize) {
      return child;
    }
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
