import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/all_customers/responsive/customer_desktop.dart';
import 'package:flutter/material.dart';

class CustomerScreen extends StatelessWidget {
  const CustomerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate2(desktop: CustomerDesktopScreen());
  }
}