import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/responsive/dashboard_mobile.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/responsive/dashboard_desktop.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/responsive/dashboard_tablet.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(
      desktop: DashboardDesktopScreen(), tablet: DashboardTabletScreen(), mobile: DashboardMobileScreen(),
    );
  }
}