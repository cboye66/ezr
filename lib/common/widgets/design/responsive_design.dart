import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/common/widgets/layouts/desktop_layout.dart';
import 'package:easyriz/common/widgets/layouts/mobile_layout.dart';
import 'package:easyriz/common/widgets/layouts/tablet_layout.dart';

import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/routes/base_routes.dart';

class ResponsiveDesign extends StatelessWidget {
  const ResponsiveDesign({super.key, required this.desktop, required this.tablet, required this.mobile});

  final Widget desktop;
  final Widget tablet;
  final Widget mobile;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        if (constraints.maxWidth >= EasyRSizes.desktopScreenSize ){
          return desktop;
        } else if (constraints.maxWidth < EasyRSizes.desktopScreenSize && constraints.maxWidth >= EasyRSizes.tabletScreenSize ) {
          return tablet;
        } else {
          return mobile;
        }
      }
    
    );
  }
}

class EResponsiveTemplate extends StatelessWidget {
  const EResponsiveTemplate({super.key, this.desktop, this.tablet, this.mobile, this.useLayout = true});

  final Widget? desktop;
  final Widget? tablet;
  final Widget? mobile;
  final bool useLayout;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ResponsiveDesign(
        desktop: useLayout ? DesktopLayout(body: desktop ) : desktop ?? Container(),
        tablet: useLayout ? TabletLayout(body: tablet ?? desktop ) : tablet ?? desktop ?? Container(),
        mobile: useLayout ? MobileLayout(body: mobile ?? desktop ) : mobile ?? desktop ?? Container(),
      ),
    );
  }
}

class EResponsiveTemplate2 extends StatelessWidget {
  const EResponsiveTemplate2({super.key, this.desktop, this.tablet, this.mobile, this.useLayout = true});

  final Widget? desktop;
  final Widget? tablet;
  final Widget? mobile;
  final bool useLayout;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ResponsiveDesign(
        desktop: useLayout ? DesktopLayout(body: desktop ) : desktop ?? Container(),
        tablet: useLayout ? TabletLayout2(body: tablet ?? desktop ) : tablet ?? desktop ?? Container(),
        mobile: useLayout ? MobileLayout2(body: mobile ?? desktop ) : mobile ?? desktop ?? Container(),
      ),
    );
  }
}

class EasyResponsiveTemplate extends StatelessWidget {
  const EasyResponsiveTemplate({super.key, this.desktop, this.tablet, this.mobile, this.useLayout = true});

  final Widget? desktop;
  final Widget? tablet;
  final Widget? mobile;
  final bool useLayout;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
         // Handle authentication state changes if needed
         //debugPrint("authenticated");
        } else {
          //debugPrint("not authenticated");
          Get.offAllNamed(BaseRoutes.login);
        }
      },
      child: Scaffold(
        body: ResponsiveDesign(
          desktop: useLayout ? DesktopLayout(body: desktop ) : desktop ?? Container(),
          tablet: useLayout ? TabletLayout(body: tablet ?? desktop ) : tablet ?? desktop ?? Container(),
          mobile: useLayout ? MobileLayout(body: mobile ?? desktop ) : mobile ?? desktop ?? Container(),
        ),
      ),
    );
  }
}