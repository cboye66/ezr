import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/features/shop/presentation/screens/order/all_orders/table/data_table.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class OrdersDesktopScreen extends StatelessWidget {
  const OrdersDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EasyRBreadcrumbsWithHeader(heading: 'Orders', breadcrumbItems: ['Orders']),
              SizedBox(height: EasyRSizes.spaceBtwSections,),

              EasyRoundedContainer(
                child: Column(
                  children: [
                    EasyRTableHeader( showLeftWidget: false),
                    
                    SizedBox(height: EasyRSizes.spaceBtwItems),
                    OrderTable(),
                  ],
                )
              )
            ],
          )
        ),
      )
    );
  }
}