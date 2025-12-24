

import 'package:flutter/material.dart';
import 'package:easyriz/common/widgets/layouts/headers/header_one.dart';
import 'package:easyriz/common/widgets/layouts/sidebars/sidebar_one.dart';

class MobileLayout extends StatelessWidget {
  MobileLayout({super.key, this.body});
  final Widget? body;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      key: scaffoldKey,
      drawer: const SidebarOne(),
      appBar: HeaderOne(scaffoldKey: scaffoldKey),
      body: SingleChildScrollView(
        child: body ?? const SizedBox(
                  width: double.infinity,
                  height: 500
        )
      )
    );
  }
}

class MobileLayout2 extends StatelessWidget {
  MobileLayout2({super.key, this.body});
  final Widget? body;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      key: scaffoldKey,
      drawer: const SidebarOne(),
      appBar: HeaderOne(scaffoldKey: scaffoldKey),
      body: body ?? const SizedBox(
                width: double.infinity,
                height: 500
      )
    );
  }
}