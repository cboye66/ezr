import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/common/widgets/loaders/animation_loader.dart';
import 'package:easyriz/common/widgets/loaders/loader_animation.dart';
import 'package:easyriz/features/shop/controllers/user/user_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/all_customers/table/customer_table.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerDesktopScreen extends StatelessWidget {
  const CustomerDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomerController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding (
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EasyRBreadcrumbsWithHeader(heading: 'Customers', breadcrumbItems: ['Customers']),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              EasyRoundedContainer(
                child: Column(
                  children: [
                    EasyRTableHeader(
                      showLeftWidget: false,
                      searchTextController: controller.searchTextController,
                      searchOnChanged: (query) => controller.searchQuery(query),
                    ),

                    SizedBox(height: EasyRSizes.spaceBtwItems,),

                    
                    Obx( 
                      () { 
                        if(controller.isLoading.value) { print('I was there for real'); return const EasyRLoaderAnimation(); }
                        if(controller.isLoading.value) return EasyRAnimationLoaderWidget(animation: EasyRImages.loadingJuggleAnimation, text: 'No brands found', height: 200, width: 200); //const EasyRLoaderAnimation();
                        return const CustomerTable();
                      }
                    )                    
                  ],
                )
              )
            ],
          )
        )
      ),
    );
  }
}