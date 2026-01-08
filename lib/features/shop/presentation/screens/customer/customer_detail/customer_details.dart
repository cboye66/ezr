import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/customer_detail/responsive/customer_details_desktop.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/customer_detail/responsive/customer_details_mobile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerDetailsScreen extends StatelessWidget {
  const CustomerDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    UserModel customer = Get.arguments;
    return EResponsiveTemplate2(desktop: CustomerDetailsDesktopScreen( customer: customer), mobile: CustomerDetailsMobileScreen(customer: customer),);
  }
}