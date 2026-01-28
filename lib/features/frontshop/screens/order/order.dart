import 'package:flutter/material.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../utils/constants/sizes.dart';
import 'widgets/order_list.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EasyRAppBar(title: Text('Order', style: Theme.of(context).textTheme.headlineSmall), showBackArrow: true,),
      body: const Padding(
        padding: EdgeInsets.all(EasyRSizes.defaultSpace),


        child: OrderListItems(),
      ),
    );
  }
}