import 'package:easyriz/data/repositories/category/category_repository.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {
  static CategoryController get instance => Get.find();

  RxBool isLoading = true.obs;
  RxList<CategoryModel> allItems = <CategoryModel>[].obs;
  RxList<CategoryModel> filteredItems = <CategoryModel>[].obs;

  RxBool flipToRedrawObx = true.obs;

  RxList<bool> selectedRows = <bool>[].obs;

  RxInt sortColumnIndex = 1.obs;
  RxBool sortAscending = true.obs;

  final searchTextController = TextEditingController();

  final _categoryRepository = Get.put(CategoryRepository());

  @override
  void onInit() async {
    super.onInit();
    // Initialization code here
    fetchData();
  }

  void fetchData() async {
    
    try {
      isLoading.value = true;
      List<CategoryModel> fetchedItems = [];
      if(allItems.isEmpty) {
        fetchedItems = await _categoryRepository.getAllCategories();
      }
      allItems.assignAll(fetchedItems);
      filteredItems.assignAll(allItems);

      selectedRows.assignAll(List.generate(allItems.length,(_) => false));

      //isLoading.value = false;
    } catch (e) {
      EasyRLoaders.errorSnackBar(title: 'Oh Snap!', message: 'An error occured while fetching data');
    } finally {
      isLoading.value = false;
    }
  }

  sortByName(int columnIndex, bool ascending) {
    sortColumnIndex.value = columnIndex;
    sortAscending.value = ascending;
    filteredItems.sort((a, b) {
      final aValue = a.name.toLowerCase();
      final bValue = b.name.toLowerCase();

      return ascending ? aValue.compareTo(bValue) : bValue.compareTo(aValue);
    });
  }

  sortByParentName(int columnIndex, bool ascending) {
    sortColumnIndex.value = columnIndex;
    sortAscending.value = ascending;
    filteredItems.sort((a, b) {
      final aValue = a.parentId?.toLowerCase();
      final bValue = b.parentId?.toLowerCase();

      return ascending ? aValue!.compareTo(bValue!) : bValue!.compareTo(aValue!);
    });
  } 

  searchQuery(String query) {
    filteredItems.assignAll(allItems.where((item) => item.name.toLowerCase().contains(query.toLowerCase())));
    // final filteredData = allItems.where((data) {
    //   return data.name.isCaseInsensitiveContainsAny(query.toLowerCase());
    // }).toList();
    // filteredItems.assignAll(filteredData);
  }

  void confirmDeleteItem(CategoryModel category) {
    Get.defaultDialog(
      title: 'Delete Item',
      titleStyle: const TextStyle(fontSize: EasyRSizes.lg, fontWeight: FontWeight.bold, ),
      content: const Text('Are you sure you want to delete this item?', style: TextStyle(fontSize: EasyRSizes.md)),
      confirm: SizedBox(
        width: 100,
        child: ElevatedButton(
          onPressed: () async => await deleteOnConfirm(category), 
          style: OutlinedButton.styleFrom(
            backgroundColor: EasyRColors.buttonPrimary,
            padding: const EdgeInsets.symmetric(vertical: EasyRSizes.buttonHeight / 2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EasyRSizes.buttonRadius))
          ),
          child: const Text('Confirm')),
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
          child: const Text('Cancel')),
      )
    );
  }
  
  deleteOnConfirm(CategoryModel category) async {
    try {
      EasyRFullScreenLoader.stopLoading();

      EasyRFullScreenLoader.popUpCircular();

      await _categoryRepository.deleteCategory(category.id);

      removeItemFromLists(category);
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.successSnackBar(title: 'Item Deleted', message: 'The category ${category.name} has been deleted');
    } catch (e) {
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(title: 'On No', message: 'Some went wrong while deleting ${e.toString()}');
    } 

  } 

  void removeItemFromLists(CategoryModel item) {
    allItems.remove(item);
    filteredItems.remove(item);
    selectedRows.assignAll(List.generate(allItems.length, (_) => false));
  }

  void addItemtoLists(CategoryModel item) {
    allItems.add(item);
    filteredItems.add(item);
    selectedRows.assignAll(List.generate(allItems.length, (index) => false));

    filteredItems.refresh();
  }

  void updateItemtoLists(CategoryModel item) {
    final itemIndex = allItems.indexWhere((i) => i.id == item.id);
    final filteredItemIndex  = filteredItems.indexWhere((i) => i == item);

    if(itemIndex != -1) allItems[itemIndex] = item;
    if(filteredItemIndex != -1) filteredItems[filteredItemIndex] = item;

    filteredItems.refresh();

    //flipToRedrawObx = flipToRedrawObx.value ? false.obs : true.obs;

  }

}