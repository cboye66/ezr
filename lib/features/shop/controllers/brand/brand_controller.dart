import 'package:easyriz/data/abstracts/base_table_controller.dart';
import 'package:easyriz/data/repositories/brand/brand_repository.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:get/get.dart';

class BrandController extends EasyRBaseController<BrandModel> {
  static BrandController get instance => Get.find();

  final _brandRepository = Get.put(BrandRepository());
  final categoryController = Get.put(CategoryController());

  // @override
  // void onInit() async {
  //   super.onInit();
  //   // await Future.delayed(const Duration(seconds: 5));
  //   // Initialization code here
  //   fetchData();
  // }

  void sortByName(int columnIndex, bool ascending) {
    sortByProperty(columnIndex, ascending, (BrandModel brand) => brand.name.toLowerCase());
  }

  @override
  bool containsSearchQuery(BrandModel brand, String query) {
    return brand.name.toLowerCase().contains(query.toLowerCase());
  }
  
  @override
  Future<void> deleteItem(BrandModel brand) async {
    await _brandRepository.deleteBrand(brand.id);
  }
  
  @override
  Future<List<BrandModel>> fetchItems() async {
    final fetchedBrands = await _brandRepository.getAllBrands();
    allItems.assignAll(fetchedBrands);

    final fetchedBrandCategories = await _brandRepository.getAllBrandCategories();

    if(categoryController.allItems.isNotEmpty) await categoryController.fetchItems();

    for (var brand in fetchedBrands ) {
      List<String> categoryIds = fetchedBrandCategories
        .where((brandCategory) => brandCategory.brandId == brand.id)
        .map((brandCategory) => brandCategory.categoryId)
        .toList();

      brand.brandCategories = categoryController.allItems
        .where((category) => categoryIds.contains(category.id))
        .toList();
    }
    return fetchedBrands;
  }

}