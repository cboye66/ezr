import 'package:easyriz/features/frontshop/controllers/variation_controller.dart';
import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/local_storage/storage_utility.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  static CartController get instance => Get.find();

  RxInt noOfCartItems = 0.obs;
  RxDouble totalCartPrice = 0.0.obs;
  RxInt productQuantityInCart = 0.obs;
  RxList<CartItemModel> cartItems= <CartItemModel>[].obs;
  final VariationController variationController = VariationController.instance;

  final EasyRLocalStorage localStorage = sl<EasyRLocalStorage>();

  CartController() {
    loadCartItems();
  } 

  void addToCart(ProductModel product) {
    if(productQuantityInCart.value < 1) {
      EasyRLoaders.customToast(message: 'Please select quantity');
      return; 
    }
    
    if(product.productType == ProductType.variable.toString() && variationController.selectedVariation.value.id.isEmpty) {
      EasyRLoaders.customToast(message: 'Please select variation');
      return; 
    }

    if(product.productType == ProductType.variable.toString() ) {
      if(variationController.selectedVariation.value.stock < 1) {
        EasyRLoaders.warningSnackBar(message: 'Selected variation does is out of stock ', title: 'Out of Stock');
        return; 
      }
    } else {
      if(product.stock < 1) {
        EasyRLoaders.warningSnackBar(message: 'Product is out of stock ', title: 'Out of Stock');
        return;
      }
    }

    final selectedCartItem = convertToCartItem(product, productQuantityInCart.value);

    int index = cartItems.indexWhere((item) => item.productId == selectedCartItem.productId && item.variationId == selectedCartItem.variationId); 
    if(index != -1) {
      cartItems[index].quantity += selectedCartItem.quantity;
    } else {
      cartItems.add(selectedCartItem);
    }

    updateCart();
    EasyRLoaders.customToast(message: 'Product added to cart');
  }

  void addOneToCart(CartItemModel cartItem) {
    int index = cartItems.indexWhere((item) => item.productId == cartItem.productId && item.variationId == cartItem.variationId);
    if(index >= 0) {
      cartItems[index].quantity += 1;
    } else {
      cartItems.add(cartItem);
    }
    updateCart();
  }

  void removeOneFromCart(CartItemModel cartItem) {
    int index = cartItems.indexWhere((item) => item.productId == cartItem.productId && item.variationId == cartItem.variationId);
    if(index >= 0) {
      if(cartItems[index].quantity > 1) {
        cartItems[index].quantity -= 1;
      } else {
        cartItems[index].quantity == 1 ? removeFromCartDialog(index) : cartItems.removeAt(index);
      }
      updateCart();
    }
  }

  void removeFromCartDialog(int index) {
    Get.defaultDialog(
      title: 'Remove Product',
      middleText: 'Are you sure you want to remove this product from the cart?',
      //textCancel: 'No',
      //textConfirm: 'Yes',
      onConfirm: () {
        cartItems.removeAt(index);
        updateCart();
        EasyRLoaders.customToast(message: 'Product has been removed from cart');
        Get.back();
      },
      onCancel: () => Get.back(),
    );
  }

  void updateAlreadyAddedProductCount(ProductModel product) {
    if(product.productType == ProductType.single.toString()) {
      
      productQuantityInCart.value = getProductQuantityInCart(product.id!);
    } else {
      final variation = variationController.selectedVariation.value;
      if(variation.id.isNotEmpty) {
        productQuantityInCart.value = getVariationQuantityInCart(product.id!, variation.id);
      } else {
        productQuantityInCart.value = 0;
      }
    }
  }

  CartItemModel convertToCartItem(ProductModel product, int quantity) {
    if(product.productType == ProductType.single.toString()) {
      variationController.resetSelectedAttributes();
    }

    final variation = variationController.selectedVariation.value;
    final isVariation = variation.id.isNotEmpty;
    final price = isVariation ? (variation.salePrice > 0 ? variation.salePrice : variation.price) : (product.salePrice > 0 ? product.salePrice : product.price);

    return CartItemModel(
      productId: product.id.toString(),
      variationId:variation.id,
      title: product.title,
      image: isVariation && variation.image.isNotEmpty ? variation.image.value : product.thumbnail,
      price: price,
      quantity: quantity,
      businessName: product.shop != null ? product.shop!.businessName : '',
      brandName: product.brand != null ? product.brand!.name : '',
      shopUserId: product.shop?.userId,
      selectedVariation: isVariation ? variation.attributeValues : null,
      currency: product.currency,
    );
  } 

  void updateCart() {
    updateCartTotals();
    saveCartItems();
    cartItems.refresh();
  }

  void updateCartTotals() {
    double calculatedTotatPrice = 0.0;
    int calculatedNoOfItems = 0;

    // noOfCartItems.value = cartItems.fold(0, (sum, item) => sum + item.quantity);
    // totalCartPrice.value = cartItems.fold(0.0, (sum, item) => sum + (item.price * item.quantity));


    for (var item in cartItems) {
      calculatedTotatPrice += item.price * item.quantity.toDouble();
      calculatedNoOfItems += item.quantity;
    }

    noOfCartItems.value = calculatedNoOfItems;
    totalCartPrice.value = calculatedTotatPrice;
  }

  void saveCartItems() {
    final cartItemStrings = cartItems.map((item) => item.toJson()).toList();
    localStorage.writeData('cartItems', cartItemStrings);
  }

  void loadCartItems() {
    final storedCartItems = localStorage.readData<List<dynamic>>('cartItems');
    if (storedCartItems != null) {
     // cartItems.value = storedCartItems.map((item) => CartItemModel.fromSnapshot(Map<String, dynamic>.from(item))).toList();
      cartItems.assignAll(storedCartItems.map((item) => CartItemModel.fromSnapshot(Map<String, dynamic>.from(item))).toList());
      updateCartTotals();
    }
  }

  int getProductQuantityInCart(String productId) {
    final cartItem = cartItems.where((item) => item.productId == productId).fold(0, (previousValue, item) => previousValue + item.quantity);
    return cartItem;
  }

  int getVariationQuantityInCart(String productId, String variationId) {
    final cartItem = cartItems.firstWhere(
      (item) => item.productId == productId && item.variationId == variationId, 
      orElse : () => CartItemModel.empty() 
    );
    return cartItem.quantity;
  }

  void clearCart() {
    productQuantityInCart.value = 0;
    cartItems.clear();
    updateCart();
  } 

}