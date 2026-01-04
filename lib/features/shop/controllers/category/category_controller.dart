import 'package:easyriz/data/abstracts/base_table_controller.dart';
import 'package:easyriz/data/repositories/category/category_repository.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:get/get.dart';

class CategoryController extends EasyRBaseController<CategoryModel> {
  static CategoryController get instance => Get.find();

  final _categoryRepository = Get.put(CategoryRepository());

  // @override
  // void onInit() async {
  //   super.onInit();
  //   // await Future.delayed(const Duration(seconds: 5));
  //   // Initialization code here
  //   fetchData();
  // }

  sortByName(int columnIndex, bool ascending) {
    sortByProperty(columnIndex, ascending, (CategoryModel category) => category.name.toLowerCase());
  }

  @override
  bool containsSearchQuery(CategoryModel category, String query) {
    return category.name.toLowerCase().contains(query.toLowerCase());
  }
  
  @override
  Future<void> deleteItem(CategoryModel category) async {
    await _categoryRepository.deleteCategory(category.id!);
  }
  
  @override
  Future<List<CategoryModel>> fetchItems() async {
    return await _categoryRepository.getAllCategories();
  }

}