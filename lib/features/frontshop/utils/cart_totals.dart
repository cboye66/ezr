import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';

class CartTotals {
  final double totalPrice;
  final int totalItems;

  const CartTotals({required this.totalPrice, required this.totalItems});
}

CartTotals computeCartTotals(List<CartItemModel> cartItems) {
  double totalPrice = 0.0;
  int totalItems = 0;
  for (final item in cartItems) {
    totalPrice += item.price * item.quantity;
    totalItems += item.quantity;
  }
  return CartTotals(totalPrice: totalPrice, totalItems: totalItems);
}
