import 'package:flutter/foundation.dart';

import '../models/product.dart';

class ShopProvider extends ChangeNotifier {
  final List<Product> products = const [
    Product(
      id: 1,
      name: 'Телефон',
      price: 1000,
      discountPercent: 20,
      stock: 5,
      rating: 4,
    ),
    Product(
      id: 2,
      name: 'Навушники',
      price: 200,
      discountPercent: 0,
      stock: 3,
      rating: 5,
    ),
    Product(
      id: 3,
      name: 'Клавіатура',
      price: 150,
      discountPercent: 10,
      stock: 0,
      rating: 3,
    ),
  ];

  final Map<int, int> _cart = {};

  List<Product> get cartProducts {
    return products.where((product) => _cart.containsKey(product.id)).toList();
  }

  int quantityFor(int productId) {
    return _cart[productId] ?? 0;
  }

  int get cartItemsCount {
    return _cart.values.fold(0, (sum, item) => sum + item);
  }

  double get total {
    double result = 0;

    for (final product in cartProducts) {
      result += product.finalPrice * quantityFor(product.id);
    }

    return result;
  }

  void addToCart(Product product, int quantity) {
    if (product.stock <= 0) {
      return;
    }

    _cart.update(
      product.id,
      (value) => value + quantity,
      ifAbsent: () => quantity,
    );
    notifyListeners();
  }

  void incrementQuantity(int productId) {
    if (!_cart.containsKey(productId)) {
      return;
    }

    _cart[productId] = _cart[productId]! + 1;
    notifyListeners();
  }

  void decrementQuantity(int productId) {
    if (!_cart.containsKey(productId)) {
      return;
    }

    if (_cart[productId]! > 1) {
      _cart[productId] = _cart[productId]! - 1;
      notifyListeners();
    }
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }
}