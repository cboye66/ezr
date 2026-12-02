import 'dart:convert';

import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/local_storage/storage_utility.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:get/get.dart';

class FavouritesController extends GetxController {
  
  static FavouritesController get instance => Get.find();

  final EasyRLocalStorage localStorage = sl();
  
  var favourites = <String, bool>{}.obs;


  @override
  void onInit() {
    super.onInit();
    loadFavourites();
  }

  Future<void> loadFavourites() async {
    final json = localStorage.readData<String>('favourites');

    if (json != null) {
      final Map<String, dynamic> storedFavourites = Map<String, dynamic>.from(jsonDecode(json));
      favourites.assignAll(storedFavourites.map((key, value) => MapEntry(key, value as bool)));
    }
  
  }

  void toggleFavouriteStatus(String productId) {
    if (favourites.containsKey(productId) && favourites[productId] == true) {
      favourites.remove(productId);
      saveFavouritesToStorage();
      favourites.refresh();
      EasyRLoaders.customToast(message: 'Removed from wishlist');
    } else {
      favourites[productId] = true;
      saveFavouritesToStorage();
      EasyRLoaders.customToast(message: 'Added to wishlist');
    }
  }

  bool isFavourite(String productId) {
    return favourites.containsKey(productId) && favourites[productId] == true;
  }
  
  void saveFavouritesToStorage() {
    final encodedFavourites = jsonEncode(favourites);
    EasyRLocalStorage.instance().writeData<String>('favourites', encodedFavourites);
  }

  Future<List<ProductModel>> favouriteProducts() async {
    final currency = ProfilesController.instance.preferredCurrency.value;
    return await ProductRepository.instance.getFavouritesProducts(favourites.keys.toList(), currency: currency);
  }
}