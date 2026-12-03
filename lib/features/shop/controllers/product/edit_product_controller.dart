import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/data/repositories/setting/setting_repository.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/features/shop/controllers/product/product_attributes_controller.dart';
import 'package:easyriz/features/shop/controllers/product/product_controller.dart';
import 'package:easyriz/features/shop/controllers/product/product_error_mapping.dart';
import 'package:easyriz/features/shop/controllers/product/product_images_controller.dart';
import 'package:easyriz/features/shop/controllers/product/product_variations_controller.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/features/shop/models/products/product_category_model.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EditProductController extends GetxController {
  static EditProductController get instance => Get.find();

  final isLoading = false.obs;
  final selectedCategoriesLoader = false.obs;
  final productType = ProductType.single.obs;
  final productVisibility = ProductVisibility.hidden.obs;

  //RxString imageURL = ''.obs;
  //final isFeatured = false.obs;

  TextEditingController title = TextEditingController();
  TextEditingController stock = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController salePrice = TextEditingController();
  TextEditingController description = TextEditingController();
  TextEditingController brandTextField = TextEditingController();

  final attributesController = Get.put(ProductAttributeController());
  final variationsController = Get.put(ProductVariationController());
  final imagesController = Get.put(ProductImagesController());
  final productRepository = Get.put(ProductRepository());

  final SupabaseClient supabaseClient = sl();

  final titleDescriptionFormKey = GlobalKey<FormState>();
  final stockPriceFormKey = GlobalKey<FormState>();

  final Rx<BrandModel?> selectedBrand = Rx<BrandModel?>(null);
  final RxList<CategoryModel> selectedCategories = <CategoryModel>[].obs;
  final List<CategoryModel> alreadyAddedCategories = <CategoryModel>[];

  RxBool thumbnailUploader = false.obs;
  RxBool additionalImagesUploader = false.obs;
  RxBool productDataUploader = false.obs;
  RxBool categoriesRelationshipUploader = false.obs;
  RxString selectedCurrency = EasyRCurrencies.defaultCurrency.obs;

  final RxBool showBrandError = false.obs;
  final RxBool showThumbnailError = false.obs;
  final RxBool showCategoryError = false.obs;

  final ScrollController scrollController = ScrollController();

  void toggleSelection(CategoryModel category) {
    if (selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
  }

  void initProductData(ProductModel product) {
    try {
      isLoading.value = true;

      title.text = product.title;
      description.text = product.description ?? '';
      productType.value = product.productType == ProductType.single.toString()
          ? ProductType.single
          : ProductType.variable;

      if (product.productType == ProductType.single.toString()) {
        stock.text = product.stock.toString();
        price.text = product.price.toString();
        salePrice.text = product.salePrice.toString();
      }

      selectedBrand.value = product.brand;
      brandTextField.text = product.brand?.name ?? '';
      selectedCurrency.value = product.currency;

      if (product.images != null) {
        imagesController.selectedThumbnailImageUrl.value = product.thumbnail;

        imagesController.additionalProductImageUrls
            .assignAll(product.images ?? []);
      }

      attributesController.productAttributes
          .assignAll(product.productAttributes ?? []);
      variationsController.productVariations
          .assignAll(product.productVariations ?? []);
      variationsController
          .initializeVariationControllers(product.productVariations ?? []);

      isLoading.value = false;

      update();
    } catch (e) {
      throw e.toString();
    }
  }

  Future<List<CategoryModel>> loadSelectedCategories(String productId) async {
    selectedCategoriesLoader.value = true;
    final productCategories =
        await productRepository.getAllProductCategories(productId);

    final categoriesController = Get.put(CategoryController());

    if (categoriesController.allItems.isEmpty) {
      await categoriesController.fetchItems();
    }

    final categoriesIds = productCategories.map((e) => e.categoryId).toList();
    final categories = categoriesController.allItems
        .where((e) => categoriesIds.contains(e.id))
        .toList();

    selectedCategories.assignAll(categories);

    alreadyAddedCategories.assignAll(categories);

    selectedCategoriesLoader.value = false;

    return categories;
  }

  Future<void> editProduct(ProductModel product) async {
    try {
      // EasyRFullScreenLoader.popUpCircular();
      showProgressDialog();

      final isConnected = await sl<NetworkManager>().isConnected();

      if (!isConnected) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      if (!titleDescriptionFormKey.currentState!.validate()) {
        EasyRFullScreenLoader.stopLoading();
        scrollController.animateTo(0, duration: const Duration(milliseconds: 400), curve: Curves.easeOut);
        return;
      }

      if (productType.value == ProductType.single &&
          !stockPriceFormKey.currentState!.validate()) {
        EasyRFullScreenLoader.stopLoading();
        scrollController.animateTo(0, duration: const Duration(milliseconds: 400), curve: Curves.easeOut);
        return;
      }

      final attrController = ProductAttributeController.instance;
      if (attrController.attributeName.text.trim().isNotEmpty ||
          attrController.attributes.text.trim().isNotEmpty) {
        EasyRFullScreenLoader.stopLoading();
        EasyRLoaders.warningSnackBar(
          title: AppLocalizations.of(Get.context!)!.error,
          message: AppLocalizations.of(Get.context!)!.nProducts('unsavedAttributeWarning'),
        );
        return;
      }

      if (selectedBrand.value == null) {
        showBrandError.value = true;
        throw 'Select Brand for this product';
      }

      if (selectedCategories.isEmpty) {
        showCategoryError.value = true;
        throw 'Select Category for this product';
      }

      if (productType.value == ProductType.variable &&
          ProductVariationController.instance.productVariations.isEmpty) {
        throw 'There are no variations for the Product Type Variable. Edit some variations or change Product Type';
      }

      if (productType.value == ProductType.variable) {
        final variations = ProductVariationController.instance.productVariations;
        final failingIndices = <int>[];
        for (int i = 0; i < variations.length; i++) {
          final v = variations[i];
          if (v.price.isNaN || v.price < 0 ||
              v.salePrice.isNaN || v.salePrice < 0 ||
              v.stock.isNaN || v.stock < 0 ||
              v.image.value.isEmpty) {
            failingIndices.add(i + 1);
          }
        }
        if (failingIndices.isNotEmpty) {
          throw 'Variation data error:${failingIndices.join(',')}';
        }
      }

      thumbnailUploader.value = true;

      final imagesController = ProductImagesController.instance;
      if (imagesController.selectedThumbnailImageUrl.value == null ||
          imagesController.selectedThumbnailImageUrl.value!.isEmpty) {
        showThumbnailError.value = true;
        throw 'Upload Product Thumbnail Image';
      }

      additionalImagesUploader.value = true;

      final variations = ProductVariationController.instance.productVariations;
      if (productType.value == ProductType.single && variations.isNotEmpty) {
        ProductVariationController.instance.resetAllValues();
        variations.value = [];
      }

      //final product = ProductModel(
      product.sku = '';
      product.isFeatured = true;
      product.title = title.text.trim();
      product.brand = selectedBrand.value;
      product.productVariations = variations;
      product.description = description.text.trim();
      product.productType = productType.value.toString();
      product.createdAt = product.createdAt;
      product.updatedAt = DateTime.now();
      product.stock = int.tryParse(stock.text.trim()) ?? 0;
      product.price = double.tryParse(price.text.trim()) ?? 0;
      product.images = imagesController.additionalProductImageUrls;
      product.salePrice = double.tryParse(salePrice.text.trim()) ?? 0;
      product.thumbnail =
          imagesController.selectedThumbnailImageUrl.value ?? '';
      product.productAttributes =
          ProductAttributeController.instance.productAttributes;
      product.shop = await Get.put(SettingsRepository()).getSettingsByUserId(supabaseClient.auth.currentUser!.id);
      product.currency = selectedCurrency.value;
      //);

      productDataUploader.value = true;

      await ProductRepository.instance.updateProduct(product);

      if (selectedCategories.isNotEmpty) {
        if (product.id!.isEmpty) throw 'Error storing relational data';

        categoriesRelationshipUploader.value = true;

        List<String> existingCategoryIds =
            alreadyAddedCategories.map((cat) => cat.id!).toList();

        for (var category in selectedCategories) {
          if (!existingCategoryIds.contains(category.id)) {
            final productCategory = ProductCategoryModel(
                productId: product.id!,
                categoryId: category.id!,
                createdAt: DateTime.now());
            await ProductRepository.instance
                .createProductCategory(productCategory);
          }
        }

        for (var existingCatId in existingCategoryIds) {
          if (!selectedCategories.any((cat) => cat.id == existingCatId)) {
            await ProductRepository.instance
                .removeProductCategory(product.id ?? '', existingCatId);
          }
        }
      }

      ProductController.instance.updateItemFromLists(product);

      // was not shown
      resetFields();

      EasyRFullScreenLoader.stopLoading();

      //EasyRLoaders.successSnackBar(title: 'Success', message: 'New product successfully added');
      showCompletionDialog();
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRFullScreenLoader.stopLoading();
      final l10n = AppLocalizations.of(Get.context!)!;
      final s = e.toString();
      final String msg;
      final key = mapProductErrorToKey(s, isEdit: true);
      if (key == 'variationDataError') {
        final indices = extractVariationRowIndices(s);
        msg = indices.map((n) => l10n.nProducts('variationRowError').replaceAll('#n', n)).join(', ');
      } else if (key == 'updateItemError') {
        msg = l10n.updateItemError;
      } else {
        msg = l10n.nProducts(key);
      }
      EasyRLoaders.errorSnackBar(title: l10n.error, message: msg);
    }
  }

  // void pickImage() async {
  //   final controller = Get.put(MediaController());

  //   List<ImageModel>? selectedImages = await controller.selectImagesFromMedia();

  //   if(selectedImages != null && selectedImages.isNotEmpty) {
  //     ImageModel selectedImage = selectedImages.first;

  //     imageURL.value = selectedImage.url;
  //   }
  // }

  void resetFields() {
    isLoading.value = false;
    productType.value = ProductType.single;
    productVisibility.value = ProductVisibility.hidden;
    stockPriceFormKey.currentState?.reset();
    titleDescriptionFormKey.currentState?.reset();

    title.clear();
    description.clear();
    stock.clear();
    price.clear();
    salePrice.clear();
    brandTextField.clear();
    selectedBrand.value = null;
    selectedCategories.clear();
    ProductVariationController.instance.resetAllValues();
    ProductAttributeController.instance.resetProductAttributes();

    thumbnailUploader.value = false;
    additionalImagesUploader.value = false;
    productDataUploader.value = false;
    categoriesRelationshipUploader.value = false;
    showBrandError.value = false;
    showThumbnailError.value = false;
    showCategoryError.value = false;
  }

  void showProgressDialog() {
    showDialog(
        context: Get.context!,
        barrierDismissible: false,
        builder: (context) => PopScope(
            child: AlertDialog(
                title: Text(
                    AppLocalizations.of(Get.context!)!.nProducts('creating')),
                content: Obx(() => Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(EasyRImages.creatingProductIllustration,
                            height: 200, width: 200),
                        const SizedBox(height: EasyRSizes.spaceBtwItems),
                        buildCheckBox(
                            AppLocalizations.of(Get.context!)!
                                .nProducts('thumbnailImage'),
                            thumbnailUploader),
                        buildCheckBox(
                            AppLocalizations.of(Get.context!)!
                                .nProducts('additionalImages'),
                            additionalImagesUploader),
                        buildCheckBox(
                            AppLocalizations.of(Get.context!)!
                                .nProducts('productDataAndVariations'),
                            productDataUploader),
                        buildCheckBox(
                            AppLocalizations.of(Get.context!)!
                                .nProducts('productCategories'),
                            categoriesRelationshipUploader),
                        const SizedBox(height: EasyRSizes.spaceBtwItems),
                        Text(AppLocalizations.of(Get.context!)!.nProducts('updatingProduct')),
                      ],
                    )))));
  }

  Widget buildCheckBox(String label, RxBool value) {
    return Row(
      children: [
        AnimatedSwitcher(
          duration: const Duration(seconds: 2),
          child: value.value
              ? const Icon(CupertinoIcons.checkmark_alt_circle_fill,
                  color: Colors.blue)
              : const Icon(CupertinoIcons.checkmark_alt_circle),
        ),
        const SizedBox(width: EasyRSizes.spaceBtwItems),
        Text(label),
      ],
    );
  }

  void showCompletionDialog() {
    Get.dialog(AlertDialog(
        title: Text(
            AppLocalizations.of(Get.context!)!.nProducts('congratulations')),
        actions: [
          TextButton(
              onPressed: () {
                Get.back();
                Get.back();
              },
              child: Text(
                  AppLocalizations.of(Get.context!)!.nProducts('goToProducts')))
        ],
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(EasyRImages.productsIllustration,
                height: 200, width: 200),
            const SizedBox(height: EasyRSizes.spaceBtwItems),
            Text(AppLocalizations.of(Get.context!)!.nProducts('congratulations'),
                style: Theme.of(Get.context!).textTheme.headlineSmall),
            const SizedBox(height: EasyRSizes.spaceBtwItems),
            Text(AppLocalizations.of(Get.context!)!.nProducts('productUpdated')),
          ],
        )));
  }
}
