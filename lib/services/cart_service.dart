import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartService extends ChangeNotifier {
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

  final Map<int, CartItem> _cart = {};

  List<Product> get cartProducts {
    return _cart.values.map((item) => item.product).toList();
  }

  List<CartItem> get cartItems {
    return _cart.values.toList();
  }

  int quantityFor(int productId) {
    return _cart[productId]?.quantity ?? 0;
  }

  int get cartItemsCount {
    int total = 0;

    for (final item in _cart.values) {
      total += item.quantity;
    }

    return total;
  }

  double get total {
    double totalPrice = 0;

    for (final item in _cart.values) {
      totalPrice += item.subtotal;
    }

    return totalPrice;
  }

  void addToCart(Product product, int quantity) {
    if (product.stock <= 0 || quantity <= 0) {
      return;
    }

    if (_cart.containsKey(product.id)) {
      final item = _cart[product.id]!;

      if (item.quantity + quantity <= product.stock) {
        item.quantity += quantity;
      } else {
        item.quantity = product.stock;
      }
    } else {
      final startQuantity = quantity <= product.stock ? quantity : product.stock;

      _cart[product.id] = CartItem(
        product: product,
        quantity: startQuantity,
      );
    }

    notifyListeners();
  }

  void incrementQuantity(int productId) {
    if (!_cart.containsKey(productId)) {
      return;
    }

    final item = _cart[productId]!;

    if (item.quantity < item.product.stock) {
      item.quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(int productId) {
    if (!_cart.containsKey(productId)) {
      return;
    }

    final item = _cart[productId]!;

    if (item.quantity > 1) {
      item.quantity--;
      notifyListeners();
    }
  }

  void removeFromCart(int productId) {
    _cart.remove(productId);
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }
}