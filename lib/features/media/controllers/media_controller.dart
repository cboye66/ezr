import 'dart:io';
import 'package:easyriz/common/widgets/loaders/circular_loader.dart';
import 'package:easyriz/features/media/controllers/media_repository.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/features/media/presentation/screens/media/widgets/media_content.dart';
import 'package:easyriz/features/media/presentation/screens/media/widgets/media_uploader.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/constants/text_strings.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/dialogs.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_size_getter/image_size_getter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MediaController extends GetxController {
  static MediaController get instance => Get.find<MediaController>();

  final initialLoadCount = 20;
  final loadMoreCount = 10;

  RxBool loading = false.obs;
  late DropzoneViewController dropzoneController;
  final ImagePicker imagePicker = ImagePicker();
  final RxBool showImagesUploaderSection = false.obs;
  final Rx<MediaCategory> selectedPath = MediaCategory.folders.obs;
  final RxList<ImageModel> selectedImagesToUpload = <ImageModel>[].obs;

  final RxList<ImageModel> allImages = <ImageModel>[].obs;
  final RxList<ImageModel> allBannerImages = <ImageModel>[].obs;
  final RxList<ImageModel> allProductImages = <ImageModel>[].obs;
  final RxList<ImageModel> allBrandImages = <ImageModel>[].obs;
  final RxList<ImageModel> allCategoryImages = <ImageModel>[].obs;
  final RxList<ImageModel> allUserImages = <ImageModel>[].obs;

  final MediaRepository mediaRepository = MediaRepository();

  final SupabaseClient supabaseClient = sl();

  void getMediaImages() async {
    try {
      loading.value = true;
      RxList<ImageModel> targetList = <ImageModel>[].obs;
      if (selectedPath.value == MediaCategory.banners) {
        targetList = allBannerImages;
      } else if (selectedPath.value == MediaCategory.products) {
        targetList = allProductImages;
      } else if (selectedPath.value == MediaCategory.brands) {
        targetList = allBrandImages;
      } else if (selectedPath.value == MediaCategory.categories) {
        targetList = allCategoryImages;
      } else {
        targetList = allUserImages;
      }

      final images = await mediaRepository.fetchImagesByMediaCategoryFromDb(
          selectedPath.value, initialLoadCount);
      targetList.assignAll(images);

      loading.value = false;
    } catch (error) {
      EasyRLoggerHelper.error(error.toString());
      loading.value = false;
      EasyRLoaders.errorSnackBar(
          title: AppLocalizations.of(Get.context!)!.error,
          message: AppLocalizations.of(Get.context!)!.nMedia('loadError'));
    }
  }

  void loadMoreImages() async {
    try {
      loading.value = true;
      RxList<ImageModel> targetList = <ImageModel>[].obs;
      if (selectedPath.value == MediaCategory.banners) {
        targetList = allBannerImages;
      } else if (selectedPath.value == MediaCategory.products) {
        targetList = allProductImages;
      } else if (selectedPath.value == MediaCategory.brands) {
        targetList = allBrandImages;
      } else if (selectedPath.value == MediaCategory.categories) {
        targetList = allCategoryImages;
      } else {
        targetList = allUserImages;
      }

      final images = await mediaRepository.fetchMoreImagesByMediaCategoryFromDb(
          selectedPath.value,
          initialLoadCount,
          targetList.last.createdAt ?? DateTime.now());
      targetList.addAll(images);

      loading.value = false;
    } catch (error) {
      EasyRLoggerHelper.error(error.toString());
      loading.value = false;
      EasyRLoaders.errorSnackBar(
          title: AppLocalizations.of(Get.context!)!.error,
          message: AppLocalizations.of(Get.context!)!.nMedia('loadError'));
    }
  }

  Future<void> selectLocalImages({bool fromCamera = false}) async {
    final User? user = supabaseClient.auth.currentUser;
    if (kIsWeb) {
      final files = await dropzoneController
          .pickFiles(multiple: true, mime: ['image/jpeg', 'image/png']);
      if (files.isNotEmpty) {
        for (var file in files) {
          //if (file is html.File) {
          final bytes = await dropzoneController.getFileData(file);
          final image = ImageModel(
            url: '',
            userId: user!.id,
            fileDI: file,
            folder: '',
            filename: file.name,
            localImageToDisplay: Uint8List.fromList(bytes),
          );
          selectedImagesToUpload.add(image);
          //  }
        }
      }
    } else {
      if (fromCamera) {
        final XFile? xFile = await imagePicker.pickImage(source: ImageSource.camera);
        if (xFile != null) {
          selectedImagesToUpload.add(ImageModel(
            url: '',
            userId: user!.id,
            folder: '',
            file: File(xFile.path),
            filename: xFile.name,
            localImageToDisplay: Uint8List.fromList(await xFile.readAsBytes()),
          ));
        }
      } else {
        final List<XFile> xFiles = await imagePicker.pickMultiImage();
        for (final xFile in xFiles) {
          selectedImagesToUpload.add(ImageModel(
            url: '',
            userId: user!.id,
            folder: '',
            file: File(xFile.path),
            filename: xFile.name,
            localImageToDisplay: Uint8List.fromList(await xFile.readAsBytes()),
          ));
        }
      }
    }
  }

  void uploadImagesConfirmation() {
    if (selectedPath.value == MediaCategory.folders) {
      EasyRLoaders.warningSnackBar(
          title: AppLocalizations.of(Get.context!)!.nMedia('selectFolder'),
          message:
              AppLocalizations.of(Get.context!)!.nMedia('selectFolderMessage'));
      return;
    }
    EasyRDialogs.defaultDialog(
      context: Get.context!,
      title: AppLocalizations.of(Get.context!)!.nMedia('upload'),
      confirmText: AppLocalizations.of(Get.context!)!.nMedia('upload'),
      content: AppLocalizations.of(Get.context!)!.nMedia('uploadConfirm'),
      onConfirm: () async => await uploadImages(),
      onCancel: () {
        Get.back();
      },
    );
  }

  Future<void> uploadImages() async {
    try {
      Get.back();

      uploadImagesLoader();

      await _doUpload();

      EasyRFullScreenLoader.stopLoading();
    } catch (error) {
      EasyRLoggerHelper.error(error.toString());
      EasyRFullScreenLoader.stopLoading();

      EasyRLoaders.warningSnackBar(
          title: AppLocalizations.of(Get.context!)!.error,
          message: AppLocalizations.of(Get.context!)!.nMedia('uploadError'));
    }
  }

  Future<List<ImageModel>> uploadImagesDirectly(
      {required List<ImageModel> images,
      required MediaCategory category}) async {
    selectedPath.value = category;
    selectedImagesToUpload.assignAll(images);
    uploadImagesLoader();
    final List<ImageModel> results = [];
    try {
      await _doUpload(resultSink: results);
    } catch (error) {
      EasyRLoggerHelper.error(error.toString());
      EasyRLoaders.warningSnackBar(
          title: AppLocalizations.of(Get.context!)!.error,
          message: AppLocalizations.of(Get.context!)!.nMedia('uploadError'));
    } finally {
      EasyRFullScreenLoader.stopLoading();
    }
    return results;
  }

  Future<void> _doUpload({List<ImageModel>? resultSink}) async {
    MediaCategory selectedCategory = selectedPath.value;

    RxList<ImageModel> targetList;

    switch (selectedCategory) {
      case MediaCategory.banners:
        targetList = allBannerImages;
        break;
      case MediaCategory.brands:
        targetList = allBrandImages;
        break;
      case MediaCategory.categories:
        targetList = allCategoryImages;
        break;
      case MediaCategory.products:
        targetList = allProductImages;
        break;
      case MediaCategory.users:
        targetList = allUserImages;
        break;
      default:
        return;
    }

    // using reverse loop to avoid concurrent modification during iteration error
    for (int i = selectedImagesToUpload.length - 1; i >= 0; i--) {
      var selectedImage = selectedImagesToUpload[i];
      final bytes = selectedImage.localImageToDisplay!;

      final ImageModel uploadedImage =
          await mediaRepository.uploadImageFileInStorage(
              file8: bytes,
              folder: getSelectedPath(),
              imageName: selectedImage.filename,
              file: selectedImage.file);

      uploadedImage.mediaCategory = selectedCategory.name;

      final id =
          await mediaRepository.uploadImageFileInDatabase(iM: uploadedImage);

      uploadedImage.id = id.toString();

      selectedImagesToUpload.removeAt(i);

      targetList.add(uploadedImage);
      resultSink?.add(uploadedImage);
    }
  }

  String getSelectedPath() {
    String path = '';
    switch (selectedPath.value) {
      case MediaCategory.banners:
        path = EasyRTexts.bannersStoragePath;
        break;
      case MediaCategory.brands:
        path = EasyRTexts.brandsStoragePath;
        break;
      case MediaCategory.categories:
        path = EasyRTexts.categoriesStoragePath;
        break;
      case MediaCategory.products:
        path = EasyRTexts.productsStoragePath;
        break;
      case MediaCategory.users:
        path = EasyRTexts.usersStoragePath;
        break;
      default:
        path = 'Others';
    }
    return path;
  }

  void uploadImagesLoader() {
    showDialog(
        context: Get.context!,
        barrierDismissible: false,
        builder: (context) => PopScope(
            canPop: false,
            child: AlertDialog(
                title: Text(
                    AppLocalizations.of(Get.context!)!.nMedia('uploading')),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(EasyRImages.uploadingImageIllustration,
                        height: 300, width: 300),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    Text(AppLocalizations.of(Get.context!)!
                        .nMedia('uploadingMessage'))
                  ],
                ))));
  }

  void removeCloudImageConfirmation(ImageModel image) {
    EasyRDialogs.defaultDialog(
      context: Get.context!,
      content: AppLocalizations.of(Get.context!)!.nMedia('deleteConfirm'),
      onConfirm: () {
        Get.back();
        removeCloudImage(image);
      },
      onCancel: () {
        Get.back();
      },
    );
  }

  void removeCloudImage(ImageModel image) async {
    try {
      Get.back();

      Get.defaultDialog(
        title: '',
        barrierDismissible: false,
        backgroundColor: Colors.transparent,
        content: const PopScope(
            canPop: false,
            child: SizedBox(
              width: 150,
              height: 150,
              child: EasyRCircularLoader(),
            )),
      );

      await mediaRepository.deleteFileFromStorage(image);

      RxList<ImageModel> targetList;

      switch (selectedPath.value) {
        case MediaCategory.banners:
          targetList = allBannerImages;
          break;
        case MediaCategory.brands:
          targetList = allBrandImages;
          break;
        case MediaCategory.categories:
          targetList = allCategoryImages;
          break;
        case MediaCategory.products:
          targetList = allProductImages;
          break;
        case MediaCategory.users:
          targetList = allUserImages;
          break;
        default:
          return;
      }

      targetList.remove(image);
      update();

      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.successSnackBar(
          title: AppLocalizations.of(Get.context!)!.success,
          message: AppLocalizations.of(Get.context!)!.nMedia('deleteSuccess'));
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(
          title: AppLocalizations.of(Get.context!)!.error,
          message: AppLocalizations.of(Get.context!)!.nMedia('deleteError'));
    }
  }

  Future<List<ImageModel>?> selectImagesFromMedia(
      {List<String>? selectedUrls,
      bool allowSelection = true,
      bool multipleSelection = false}) async {
    showImagesUploaderSection.value = true;

    List<ImageModel>? selectedImages = await Get.bottomSheet<List<ImageModel>>(
        isScrollControlled: true,
        backgroundColor: EasyRColors.primaryBackground,
        FractionallySizedBox(
            heightFactor: 1,
            child: SingleChildScrollView(
                child: Padding(
              padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
              child: Column(
                children: [
                  const MediaUploader(),
                  MediaContent(
                      allowSelection: allowSelection,
                      allowMultipleSelection: multipleSelection,
                      alreadySelectedUrls: selectedUrls ?? [])
                ],
              ),
            ))));

    return selectedImages;
  }
}
