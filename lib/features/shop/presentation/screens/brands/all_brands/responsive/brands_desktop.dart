import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/common/widgets/loaders/animation_loader.dart';
import 'package:easyriz/features/shop/controllers/brand/brand_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/brands/all_brands/table/brand_table.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BrandsDesktopScreen extends StatelessWidget {
  const BrandsDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BrandController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EasyRBreadcrumbsWithHeader(heading: AppLocalizations.of(context)!.nSideBarItems('brands'), 
              breadcrumbItems: [AppLocalizations.of(context)!.nSideBarItems('brands')]),
              // Your desktop layout widgets go here
              const SizedBox(height: EasyRSizes.spaceBtwSections,),
              EasyRoundedContainer(
                child: Column(
                  children: [
                    EasyRTableHeader(buttonText: AppLocalizations.of(context)!.nBrands('new'), 
                      onPressed: () => Get.toNamed(BaseRoutes.createBrand),
                      searchTextController: controller.searchTextController,
                      searchOnChanged: (query) => controller.searchQuery(query),                    
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwSections,),

                    Obx(() {
                        if(controller.isLoading.value) return EasyRAnimationLoaderWidget(animation: EasyRImages.loadingJuggleAnimation, text: AppLocalizations.of(context)!.nBrands('0'), height: 200, width: 200); //const EasyRLoaderAnimation();
                        return const BrandTable();
                      }
                    ),

                    
                  ],
                ),
              ),
            ],
          ),
         
        
        ),
      ),
    );
  }
}