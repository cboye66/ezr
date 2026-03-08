import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class EasyRBaseController<T> extends GetxController {
  RxBool isLoading = false.obs;

  RxList<T> allItems = <T>[].obs;
  RxList<T> filteredItems = <T>[].obs;

  RxBool flipToRedrawObx = true.obs;

  RxList<bool> selectedRows = <bool>[].obs;

  RxInt sortColumnIndex = 1.obs;
  RxBool sortAscending = true.obs;

  final searchTextController = TextEditingController();

  @override
  void onInit() {
    fetchData();

    super.onInit();
  }

  Future<List<T>> fetchItems();
  Future<void> deleteItem(T item);

  bool containsSearchQuery(T item, String query);

  void fetchData() async {
    try {
      isLoading.value = true;
      List<T> fetchedItems = [];
      if (allItems.isEmpty) {
        fetchedItems = await fetchItems();
      }
      allItems.assignAll(fetchedItems);
      filteredItems.assignAll(allItems);

      selectedRows.assignAll(List.generate(allItems.length, (_) => false));
      if (allItems.isNotEmpty) {
        isLoading.value = false;
      }
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
    } 
  }

  searchQuery(String query) {
    filteredItems
        .assignAll(allItems.where((item) => containsSearchQuery(item, query)));
  }

  void sortByProperty(
      int sortColumnIndex, bool ascending, Function(T) property) {
    this.sortColumnIndex.value = sortColumnIndex;
    sortAscending.value = ascending;
    filteredItems.sort((a, b) {
      return ascending
          ? property(a).compareTo(property(b))
          : property(b).compareTo(property(a));
    });
  }

  void removeItemFromLists(T item) {
    allItems.remove(item);
    filteredItems.remove(item);
    selectedRows.assignAll(List.generate(allItems.length, (_) => false));
  }

  void addItemToLists(T item) {
    allItems.add(item);
    filteredItems.add(item);
    selectedRows.assignAll(List.generate(allItems.length, (index) => false));

    filteredItems.refresh();
  }

  void updateItemFromLists(T item) {
    final itemIndex = allItems.indexWhere((i) => i == item);
    final filteredItemIndex = filteredItems.indexWhere((i) => i == item);

    if (itemIndex != -1) allItems[itemIndex] = item;
    if (filteredItemIndex != -1) filteredItems[filteredItemIndex] = item;

    filteredItems.refresh();
    flipToRedrawObx.value = flipToRedrawObx.value ? false : true;
  }

  void confirmDeleteItem(T category) {
    Get.defaultDialog(
      title: AppLocalizations.of(Get.context!)!.deleteItem,
      titleStyle: const TextStyle(fontSize: EasyRSizes.lg, fontWeight: FontWeight.bold, ),
      content: Text(AppLocalizations.of(Get.context!)!.deleteAsk, style: TextStyle(fontSize: EasyRSizes.md)),
      confirm: SizedBox(
        width: 100,
        child: ElevatedButton(
          onPressed: () async => await deleteOnConfirm(category), 
          style: OutlinedButton.styleFrom(
            backgroundColor: EasyRColors.buttonPrimary,
            padding: const EdgeInsets.symmetric(vertical: EasyRSizes.buttonHeight / 2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EasyRSizes.buttonRadius))
          ),
          child: Text(AppLocalizations.of(Get.context!)!.confirm)),
      ),
      cancel: SizedBox(
        width: 100,
        child: ElevatedButton(
          onPressed: () async =>  Get.back(), 
          style: OutlinedButton.styleFrom(
            backgroundColor: EasyRColors.buttonPrimary,
            padding: const EdgeInsets.symmetric(vertical: EasyRSizes.buttonHeight / 2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EasyRSizes.buttonRadius))
          ),
          child: Text(AppLocalizations.of(Get.context!)!.cancel)),
      )
    );
  }    

  deleteOnConfirm(T item) async {
    try {
      EasyRFullScreenLoader.stopLoading();

      EasyRFullScreenLoader.popUpCircular();

      await deleteItem(item);

      removeItemFromLists(item);
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.itemDeleted, message: AppLocalizations.of(Get.context!)!.deleteSuccess);
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.deleteItemError);
    } 

  } 

}
