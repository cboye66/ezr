
import 'package:flutter/material.dart';
import 'package:easyriz/common/widgets/layouts/headers/header_one.dart';
import 'package:easyriz/common/widgets/layouts/sidebars/sidebar_one.dart';

class TabletLayout extends StatelessWidget {
  TabletLayout({super.key, this.body});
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

class TabletLayout2 extends StatelessWidget {
  TabletLayout2({super.key, this.body});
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