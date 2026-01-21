import 'package:flutter/material.dart';

import 'curve_edges.dart';

class EasyRCurvedEdgesWidget extends StatelessWidget {
  const EasyRCurvedEdgesWidget({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: EasyRCustomCurvedEdge(),
      child: child,
    );
  }
}