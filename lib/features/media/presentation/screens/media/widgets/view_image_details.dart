import 'package:clipboard/clipboard.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ImagePopUp extends StatelessWidget {
  const ImagePopUp({super.key, required this.image});

  final ImageModel image;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusLg)),
        child: EasyRoundedContainer(
          width: EasyRDeviceUtils.isDesktopScreen(context) ? MediaQuery.of(context).size.width * 0.4 : double.infinity,
          padding: EdgeInsets.all(EasyRSizes.spaceBtwItems),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                child: Stack(
                  children: [
                    EasyRoundedContainer(
                      backgroundColor: EasyRColors.primaryBackground,
                      child: EasyRoundedImage(
                        width: EasyRDeviceUtils.isDesktopScreen(context) ? MediaQuery.of(context).size.width * 0.4 : double.infinity,
                        height: MediaQuery.of(context).size.height * 0.4,
                        imageType: ImageType.network,
                        applyImageRadius: true,
                        image: image.url,
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: IconButton(onPressed: () => Get.back(), icon: Icon(Iconsax.close_circle)),
                    )
                  ],
                ),
              ),
              Divider(),
              SizedBox(height: EasyRSizes.spaceBtwItems,),

              Row(
                children: [
                  Expanded(child: Text('Image Name:', style: Theme.of(context).textTheme.bodyLarge)),
                  Expanded(flex: 3, child: Text(image.filename, style: Theme.of(context).textTheme.titleLarge)),

                ],
              ),

              Row(
                children: [
                  Expanded(child: Text('Image URL:', style: Theme.of(context).textTheme.bodyLarge)),
                  Expanded(flex: 2, child: Text(image.url, style: Theme.of(context).textTheme.titleLarge, overflow: TextOverflow.ellipsis,)),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        FlutterClipboard.copy(image.url).then((onValue) => EasyRLoaders.customToast(message: 'URL copied'));
                      }, 
                      child: const Text('Copy URL'),
                    )
                  )
                ]
              ),
              SizedBox(height: EasyRSizes.spaceBtwItems,),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 300,
                    child: TextButton(
                      onPressed: () => MediaController.instance.removeCloudImageConfirmation(image), 
                      child: Text('Delete Image', style: TextStyle(color: Colors.red),)
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}