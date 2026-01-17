import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/features/media/presentation/screens/media/widgets/media_folder_drop_down.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:get/get.dart';

class MediaUploader extends StatelessWidget {
  const MediaUploader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = MediaController.instance;
    return Obx(
      () => controller.showImagesUploaderSection.value
          ? Column(
              children: [
                EasyRoundedContainer(
                  showBorder: true,
                  height: 250,
                  borderColor: EasyRColors.borderPrimary,
                  backgroundColor: EasyRColors.primaryBackground,
                  padding: EdgeInsets.all(EasyRSizes.defaultSpace),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                          child: Stack(
                        alignment: Alignment.center,
                        children: [
                          kIsWeb
                              ? DropzoneView(
                                  mime: const ['image/jpeg', 'image/png'],
                                  cursor: CursorType.Default,
                                  operation: DragOperation.copy,
                                  onLoaded: () => print('zone loaded'),
                                  onError: (value) => print("Error: $value"),
                                  onHover: () => print("Zone hovered"),
                                  onLeave: () => print("Zone left"),
                                  onCreated: (ctrl) =>
                                      controller.dropzoneController = ctrl,
                                  onDropFile: (file) async {
                                    try {
                                      final bytes = await controller
                                          .dropzoneController
                                          .getFileData(file);
                                      final image = ImageModel(
                                        url: '',
                                        //file: File(bytes.toString()),
                                        fileDI: file,
                                        folder: '',
                                        filename: file.name,
                                        localImageToDisplay:
                                            Uint8List.fromList(bytes),
                                      );
                                      controller.selectedImagesToUpload
                                          .add(image);
                                    } catch (error) {
                                      print('Unknown file error: $error');
                                    }
                                  },
                                  onDropInvalid: (value) =>
                                      print('Drop invalid MIME $value'),
                                  onDropFiles: (value) =>
                                      print('Drop multiple $value'),
                                )
                              : SizedBox(width: double.infinity),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(EasyRImages.defaultMultiImageIcon,
                                  color: const Color.fromARGB(255, 5, 57, 147),
                                  width: 50,
                                  height: 50),
                              //IconButton(onPressed: () => controller.selectLocalImages(fromCamera: true), icon: Icon(Iconsax.camera)),
                              const SizedBox(height: EasyRSizes.spaceBtwItems),
                              kIsWeb
                                  ? Text(AppLocalizations.of(Get.context!)!
                                      .nMedia('dragDrop'))
                                  : Text(AppLocalizations.of(Get.context!)!
                                      .nMedia('addImages')),
                              const SizedBox(height: EasyRSizes.spaceBtwItems),
                              OutlinedButton(
                                  onPressed: () =>
                                      controller.selectLocalImages(),
                                  child: Text(AppLocalizations.of(Get.context!)!
                                      .nMedia('selectMedia'))),
                            ],
                          )
                        ],
                      ))
                    ],
                  ),
                ),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
                if (controller.selectedImagesToUpload.isNotEmpty)
                  EasyRoundedContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Text(
                                    AppLocalizations.of(context)!
                                        .nMedia('selectFolder'),
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall),
                                const SizedBox(width: EasyRSizes.spaceBtwItems),
                                MediaFolderDropDown(
                                    onChanged: (MediaCategory? newValue) {
                                  if (newValue != null) {
                                    controller.selectedPath.value = newValue;
                                  }
                                }),
                              ],
                            ),
                            Row(
                              children: [
                                TextButton(
                                    onPressed: () => controller
                                        .selectedImagesToUpload
                                        .clear(),
                                    child: const Text('Remove All')),
                                SizedBox(
                                  height: EasyRSizes.spaceBtwItems,
                                ),
                                EasyRDeviceUtils.isMobileScreen(context)
                                    ? SizedBox.shrink()
                                    : SizedBox(
                                        width: EasyRSizes.buttonWidth,
                                        child: ElevatedButton(
                                            onPressed: () => controller
                                                .uploadImagesConfirmation(),
                                            child: Text('Upload')))
                              ],
                            ),
                          ],
                        ),
                        SizedBox(
                          height: EasyRSizes.spaceBtwSections,
                        ),
                        Wrap(
                          alignment: WrapAlignment.start,
                          spacing: EasyRSizes.spaceBtwItems / 2,
                          runSpacing: EasyRSizes.spaceBtwItems / 2,
                          //children: controller.selectedImagesToUpload.where(image => image.localImageToDisplay != null).map(el => EasyRoundedImage(imageType: ))
                          children: controller.selectedImagesToUpload
                              .where(
                                  (image) => image.localImageToDisplay != null)
                              .map((element) => EasyRoundedImage(
                                    imageType: ImageType.memory,
                                    width: 90,
                                    height: 90,
                                    padding: EasyRSizes.sm,
                                    memoryImage: element.localImageToDisplay,
                                    backgroundColor:
                                        EasyRColors.primaryBackground,
                                  ))
                              .toList(),
                          // children: List.generate(7, (i) {
                          //   return EasyRoundedImage(
                          //     imageType: ImageType.asset,
                          //     width: 90,
                          //     height: 90,
                          //     padding: EasyRSizes.sm,
                          //     image: EasyRImages.darkAppLogo,
                          //     //memoryImage: element.localImageToDisplay,
                          //     backgroundColor: EasyRColors.primaryBackground,
                          //   );
                          // })
                        ),
                        SizedBox(
                          height: EasyRSizes.spaceBtwSections,
                        ),
                        EasyRDeviceUtils.isMobileScreen(context)
                            ? SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                    onPressed: () =>
                                        controller.uploadImagesConfirmation(),
                                    child: const Text('Upload')))
                            : const SizedBox.shrink(),
                      ],
                    ),
                  )
              ],
            )
          : SizedBox.shrink(),
    );
  }
}
