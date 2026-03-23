import 'package:flutter_test/flutter_test.dart';
import 'package:pz122/models/product.dart';

void main() {
  group('Product', () {
    test('finalPrice returns original price when discount is 0', () {
      const product = Product(
        id: 1,
        name: 'Навушники',
        price: 200,
        discountPercent: 0,
        stock: 3,
        rating: 5,
      );

      expect(product.finalPrice, 200);
    });

    test('finalPrice returns discounted price when discount exists', () {
      const product = Product(
        id: 1,
        name: 'Телефон',
        price: 1000,
        discountPercent: 20,
        stock: 5,
        rating: 4,
      );

      expect(product.finalPrice, 800);
    });
  });
}