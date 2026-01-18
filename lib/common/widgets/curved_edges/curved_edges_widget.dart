import 'package:flutter/material.dart';

class EasyCurvedEdge extends StatelessWidget {
  const EasyCurvedEdge({
    super.key, this.child,
  });

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(0.0),
        topRight: Radius.circular(0.0),
        bottomRight: Radius.circular(30.0),
        bottomLeft: Radius.circular(30.0),
      ),             
      child: child,
    );
  }
}