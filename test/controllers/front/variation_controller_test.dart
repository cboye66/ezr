import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/frontshop/controllers/images_controller.dart';
import 'package:easyriz/features/frontshop/controllers/variation_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/features/shop/models/products/product_variation_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import '../../helpers/test_fixtures.dart';
import 'front_test_support.dart';

ProductVariationModel variation(String id, Map<String, String> attrs,
        {int stock = 5, double price = 100, double sale = 0, String image = ''}) =>
    ProductVariationModel(id: id, attributeValues: attrs, stock: stock, price: price, salePrice: sale, image: image);

void main() {
  late VariationController c;
  late ProductModel product;

  setUp(() async {
    await setUpFront();
    c = VariationController();
    sl.registerSingleton<VariationController>(c);
    Get.put<VariationController>(c);
    Get.put(ImagesController());
    Get.put(CartController());
    product = TestFixtures.simpleProduct(id: 'prod-v');
    product.productType = ProductType.variable.toString();
    product.productVariations = [
      variation('v1', {'Size': 'S', 'Color': 'Red'}, sale: 80, image: 'red.jpg'),
      variation('v2', {'Size': 'M', 'Color': 'Red'}, stock: 0),
    ];
  });

  tearDown(tearDownFront);

  test('selecting a partial attribute set matches no variation', () {
    c.onAttributeSelected(product, 'Size', 'S');

    expect(c.selectedVariation.value.id, '');
    expect(c.variationStockStatus.value, 'Out of Stock');
  });

  test('selecting all attributes resolves the variation, price, stock and image', () {
    c.onAttributeSelected(product, 'Size', 'S');
    c.onAttributeSelected(product, 'Color', 'Red');

    expect(c.selectedVariation.value.id, 'v1');
    expect(c.getVariationPrice(), '80.0');
    expect(c.variationStockStatus.value, 'In Stock');
    expect(ImagesController.instance.selectedProductImage.value, 'red.jpg');
  });

  test('out-of-stock variation reports Out of Stock', () {
    c.onAttributeSelected(product, 'Size', 'M');
    c.onAttributeSelected(product, 'Color', 'Red');

    expect(c.selectedVariation.value.id, 'v2');
    expect(c.variationStockStatus.value, 'Out of Stock');
  });

  test('getAttributesAvailabilityInVariation only includes in-stock values', () {
    expect(c.getAttributesAvailabilityInVariation(product.productVariations!, 'Size'), {'S'});
    expect(c.getAttributesAvailabilityInVariation(product.productVariations!, 'Color'), {'Red'});
  });

  test('resetSelectedAttributes clears selection state', () {
    c.onAttributeSelected(product, 'Size', 'S');
    c.onAttributeSelected(product, 'Color', 'Red');

    c.resetSelectedAttributes();

    expect(c.selectedAttributes, isEmpty);
    expect(c.selectedVariation.value.id, '');
    expect(c.variationStockStatus.value, '');
  });
}
