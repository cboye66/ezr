import 'dart:io';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/features/shop/models/products/product_variation_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductImagesController extends GetxController {

  static ProductImagesController get instance => Get.find();

  Rx<String?> selectedThumbnailImageUrl = Rx<String?>(null);

  final RxList<String> additionalProductImageUrls = <String>[].obs;

  final ImagePicker _imagePicker = ImagePicker();

  Future<_ImageSource?> _showSourcePicker() async {
    if (kIsWeb) return _ImageSource.mediaLibrary;

    return await Get.bottomSheet<_ImageSource>(
      backgroundColor: EasyRColors.primaryBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(EasyRSizes.borderRadiusLg)),
      ),
      Container(
        padding: const EdgeInsets.symmetric(
            vertical: EasyRSizes.defaultSpace,
            horizontal: EasyRSizes.defaultSpace),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: EasyRSizes.spaceBtwItems),
              child: Text(
                AppLocalizations.of(Get.context!)!.nMedia('selectImageSource'),
                style: Theme.of(Get.context!).textTheme.headlineSmall,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: Text(AppLocalizations.of(Get.context!)!.nMedia('takePhoto')),
              onTap: () => Get.back(result: _ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(AppLocalizations.of(Get.context!)!.nMedia('fromGallery')),
              onTap: () => Get.back(result: _ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.cloud_outlined),
              title: Text(AppLocalizations.of(Get.context!)!.nMedia('mediaLibrary')),
              onTap: () => Get.back(result: _ImageSource.mediaLibrary),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwItems),
          ],
        ),
      ),
    );
  }

  Future<List<ImageModel>?> _pickFromDevice(
      {required bool fromCamera, required bool allowMultiple}) async {
    final SupabaseClient supabaseClient = sl();
    final user = supabaseClient.auth.currentUser;
    if (user == null) return null;

    if (fromCamera) {
      final XFile? xFile =
          await _imagePicker.pickImage(source: ImageSource.camera);
      if (xFile == null) return null;
      return [
        ImageModel(
          url: '',
          userId: user.id,
          folder: '',
          file: File(xFile.path),
          filename: xFile.name,
          localImageToDisplay: Uint8List.fromList(await xFile.readAsBytes()),
        )
      ];
    } else {
      final List<XFile> xFiles = allowMultiple
          ? await _imagePicker.pickMultiImage()
          : [
              if (await _imagePicker.pickImage(source: ImageSource.gallery)
                  case final f?)
                f
            ];
      return [
        for (final xFile in xFiles)
          ImageModel(
            url: '',
            userId: user.id,
            folder: '',
            file: File(xFile.path),
            filename: xFile.name,
            localImageToDisplay:
                Uint8List.fromList(await xFile.readAsBytes()),
          )
      ];
    }
  }

  Future<void> _uploadPickedAndAssignUrl(
      List<ImageModel> picked, void Function(String url) onUploaded) async {
    final mediaController = Get.put(MediaController());
    final uploaded = await mediaController.uploadImagesDirectly(
        images: picked, category: MediaCategory.products);
    if (uploaded.isNotEmpty) {
      onUploaded(uploaded.last.url);
    }
  }

  void selectThumbnailImage() async {
    final source = await _showSourcePicker();
    if (source == null) return;

    if (source == _ImageSource.mediaLibrary) {
      final controller = Get.put(MediaController());
      final selected = await controller.selectImagesFromMedia();
      if (selected != null && selected.isNotEmpty) {
        selectedThumbnailImageUrl.value = selected.first.url;
      }
    } else {
      final picked = await _pickFromDevice(
          fromCamera: source == _ImageSource.camera, allowMultiple: false);
      if (picked != null && picked.isNotEmpty) {
        await _uploadPickedAndAssignUrl(picked, (url) {
          selectedThumbnailImageUrl.value = url;
        });
      }
    }
  }

  void selectMultipleProductImages() async {
    final source = await _showSourcePicker();
    if (source == null) return;

    if (source == _ImageSource.mediaLibrary) {
      final controller = Get.put(MediaController());
      final selected = await controller.selectImagesFromMedia(
          multipleSelection: true, selectedUrls: additionalProductImageUrls);
      if (selected != null && selected.isNotEmpty) {
        additionalProductImageUrls.assignAll(selected.map((e) => e.url));
      }
    } else {
      final picked = await _pickFromDevice(
          fromCamera: source == _ImageSource.camera,
          allowMultiple: source != _ImageSource.camera);
      if (picked != null && picked.isNotEmpty) {
        await _uploadPickedAndAssignUrl(picked, (url) {
          if (url.isNotEmpty) additionalProductImageUrls.add(url);
        });
      }
    }
  }

  void selectVariationImage(ProductVariationModel variation) async {
    final source = await _showSourcePicker();
    if (source == null) return;

    if (source == _ImageSource.mediaLibrary) {
      final controller = Get.put(MediaController());
      final selected = await controller.selectImagesFromMedia();
      if (selected != null && selected.isNotEmpty) {
        variation.image.value = selected.first.url;
      }
    } else {
      final picked = await _pickFromDevice(
          fromCamera: source == _ImageSource.camera, allowMultiple: false);
      if (picked != null && picked.isNotEmpty) {
        await _uploadPickedAndAssignUrl(picked, (url) {
          variation.image.value = url;
        });
      }
    }
  }

  Future<void> removeImage(int index) async {
    additionalProductImageUrls.removeAt(index);
  }
}

enum _ImageSource { camera, gallery, mediaLibrary }
