import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/presentation/screens/media/widgets/media_content.dart';
import 'package:easyriz/features/media/presentation/screens/media/widgets/media_uploader.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class MediaTabletMobileScreen extends StatelessWidget {
  const MediaTabletMobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MediaController());
    return Padding(
        padding: EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                EasyRBreadcrumbsWithHeader(heading: 'Media', breadcrumbItems: ['Media Screen']),
      
                SizedBox(
                  width: EasyRSizes.buttonWidth * 1.2,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: EasyRColors.buttonPrimary),
                    onPressed: () => controller.showImagesUploaderSection.value = !controller.showImagesUploaderSection.value, 
                    label: const Text('Add Images'),
                    icon: const Icon(Iconsax.document_upload)
                  ),
                )
              ],
            ),
            SizedBox(height: EasyRSizes.spaceBtwSections,),

            MediaUploader(),
            SizedBox(height: EasyRSizes.spaceBtwSections,),  
            MediaContent(allowSelection: false, allowMultipleSelection: false,)
          ],
        )
    );
  }
}