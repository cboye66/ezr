import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/media/presentation/screens/media/responsive/media_desktop_screen.dart';
import 'package:easyriz/features/media/presentation/screens/media/responsive/media_tablet_mobile_screen.dart';
import 'package:flutter/material.dart';

class MediaScreen extends StatelessWidget {
  const MediaScreen
({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(
      desktop: MediaDesktopScreen(), tablet: MediaTabletMobileScreen(), mobile: MediaTabletMobileScreen()
    );
  }
}