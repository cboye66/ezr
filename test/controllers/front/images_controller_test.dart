import 'package:easyriz/features/frontshop/controllers/images_controller.dart';
import 'package:easyriz/features/shop/models/products/product_variation_model.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_fixtures.dart';

void main() {
  late ImagesController c;

  setUp(() => c = ImagesController());

  test('getAllProductImages combines thumbnail, images and variation images without duplicates', () {
    final product = TestFixtures.simpleProduct();
    product.images = ['a.jpg', product.thumbnail];
    product.productVariations = [
      ProductVariationModel(id: 'v1', image: 'v1.jpg', attributeValues: {}),
      ProductVariationModel(id: 'v2', image: 'a.jpg', attributeValues: {}),
    ];

    expect(c.getAllProductImages(product), [product.thumbnail, 'a.jpg', 'v1.jpg']);
    expect(c.selectedProductImage.value, product.thumbnail);
  });

  test('getAllProductImages handles a product without variations', () {
    final product = TestFixtures.simpleProduct();

    expect(c.getAllProductImages(product), [product.thumbnail]);
  });
}
