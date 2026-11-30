import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/utils/constants/enums.dart';

const int kLowStockThreshold = 5;

int productTotalStock(ProductModel p) {
  if (p.productType == ProductType.single.toString() ||
      (p.productVariations?.isEmpty ?? true)) {
    return p.stock;
  }
  return p.productVariations!.fold(0, (sum, v) => sum + v.stock);
}

bool productIsLowStock(ProductModel p) {
  final total = productTotalStock(p);
  return total > 0 && total <= kLowStockThreshold;
}
