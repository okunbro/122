import 'package:flutter_test/flutter_test.dart';
import 'package:pz122/models/cart_item.dart';
import 'package:pz122/models/product.dart';

void main() {
  group('CartItem', () {
    test('subtotal is correct for quantity 1', () {
      const product = Product(
        id: 1,
        name: 'Телефон',
        price: 1000,
        discountPercent: 20,
        stock: 5,
        rating: 4,
      );

      final item = CartItem(product: product);

      expect(item.quantity, 1);
      expect(item.subtotal, 800);
    });

    test('subtotal is correct for quantity 2', () {
      const product = Product(
        id: 1,
        name: 'Телефон',
        price: 1000,
        discountPercent: 20,
        stock: 5,
        rating: 4,
      );

      final item = CartItem(product: product, quantity: 2);

      expect(item.subtotal, 1600);
    });
  });
}