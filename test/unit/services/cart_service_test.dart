import 'package:flutter_test/flutter_test.dart';
import 'package:pz122/services/cart_service.dart';

void main() {
  group('CartService', () {
    test('starts with empty cart', () {
      final service = CartService();

      expect(service.cartItems, isEmpty);
      expect(service.cartProducts, isEmpty);
      expect(service.cartItemsCount, 0);
      expect(service.total, 0);
    });

    test('addToCart adds product to cart', () {
      final service = CartService();
      final product = service.products.first;

      service.addToCart(product, 1);

      expect(service.cartItems.length, 1);
      expect(service.cartProducts.length, 1);
      expect(service.quantityFor(product.id), 1);
      expect(service.cartItemsCount, 1);
      expect(service.total, 800);
    });

    test('addToCart does not exceed stock', () {
      final service = CartService();
      final product = service.products.first;

      service.addToCart(product, 10);

      expect(service.quantityFor(product.id), 5);
      expect(service.cartItemsCount, 5);
      expect(service.total, 4000);
    });

    test('incrementQuantity increases quantity', () {
      final service = CartService();
      final product = service.products.first;

      service.addToCart(product, 1);
      service.incrementQuantity(product.id);

      expect(service.quantityFor(product.id), 2);
      expect(service.total, 1600);
    });

    test('incrementQuantity does not exceed stock', () {
      final service = CartService();
      final product = service.products.first;

      service.addToCart(product, 5);
      service.incrementQuantity(product.id);

      expect(service.quantityFor(product.id), 5);
      expect(service.total, 4000);
    });

    test('decrementQuantity decreases quantity but not below 1', () {
      final service = CartService();
      final product = service.products.first;

      service.addToCart(product, 2);
      service.decrementQuantity(product.id);

      expect(service.quantityFor(product.id), 1);
      expect(service.total, 800);

      service.decrementQuantity(product.id);

      expect(service.quantityFor(product.id), 1);
      expect(service.total, 800);
    });

    test('removeFromCart removes product from cart', () {
      final service = CartService();
      final product = service.products.first;

      service.addToCart(product, 1);
      service.removeFromCart(product.id);

      expect(service.cartItems, isEmpty);
      expect(service.cartProducts, isEmpty);
      expect(service.quantityFor(product.id), 0);
      expect(service.total, 0);
    });

    test('clearCart clears all cart data', () {
      final service = CartService();

      service.addToCart(service.products[0], 1);
      service.addToCart(service.products[1], 2);

      service.clearCart();

      expect(service.cartItems, isEmpty);
      expect(service.cartProducts, isEmpty);
      expect(service.cartItemsCount, 0);
      expect(service.total, 0);
    });
  });
}