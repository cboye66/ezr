import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/shop/controllers/user/user_detail_controller.dart';
import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/customer_detail/widget/customer_info.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/customer_detail/widget/customer_orders.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/customer_detail/widget/shipping_address.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../l10n/app_localizations.dart';

class CustomerDetailsDesktopScreen extends StatelessWidget {
  const CustomerDetailsDesktopScreen({super.key, required this.customer});

  final UserModel customer;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomerDetailController());
    controller.customer.value = customer;
    return Scaffold(
        body: SingleChildScrollView(
            child: Padding(
                padding: EdgeInsets.all(EasyRSizes.defaultSpace),
                child: Column(children: [
                  EasyRBreadcrumbsWithHeader(
                      heading: customer.fullName,
                      breadcrumbItems: [
                        BaseRoutes.customers,
                        AppLocalizations.of(context)!.nCustomers('details')
                      ]),
                  const SizedBox(
                    height: EasyRSizes.spaceBtwSections,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                          child: Column(
                        children: [
                          CustomerInfo(customer: customer),
                          const SizedBox(height: EasyRSizes.spaceBtwSections),
                          const ShippingAddress(),
                        ],
                      )),
                      const SizedBox(
                        width: EasyRSizes.spaceBtwSections,
                      ),
                      const Expanded(flex: 2, child: CustomerOrders())
                    ],
                  ),
                ]))));
  }
}
