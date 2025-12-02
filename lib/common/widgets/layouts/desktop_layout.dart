import 'package:flutter/material.dart';
import 'package:easyriz/common/widgets/layouts/headers/header_one.dart';
import 'package:easyriz/common/widgets/layouts/sidebars/sidebar_one.dart';

class DesktopLayout extends StatelessWidget {
  const DesktopLayout({super.key, this.body});

  final Widget? body;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Row(
        children: [
          const Expanded(
            child: SidebarOne()
          ),
          Expanded(
            flex: 5,
            child: Column(
              children: [ 
                const HeaderOne(),               
                Expanded(
                  child: body ?? const SizedBox(
                    width: double.infinity,
                    height: 300
                  ),
                )
              ],
            )
          )
        ],
      )
    );
  }
}