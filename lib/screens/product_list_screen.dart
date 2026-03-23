import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/cart_service.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = context.read<CartService>().products;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Магазин'),
        actions: const [
          _CartButton(),
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        children: products
            .map(
              (product) => Padding(
                padding: const EdgeInsets.all(8),
                child: ProductCard(
                  product: product,
                  onAddToCart: (quantity) {
                    context.read<CartService>().addToCart(product, quantity);
                  },
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _CartButton extends StatelessWidget {
  const _CartButton();

  @override
  Widget build(BuildContext context) {
    final cartCount = context.select<CartService, int>(
      (service) => service.cartItemsCount,
    );

    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          key: const Key('open_cart_button'),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const CartScreen(),
              ),
            );
          },
          icon: const Icon(Icons.shopping_cart),
        ),
        if (cartCount > 0)
          Positioned(
            right: 8,
            top: 8,
            child: IgnorePointer(
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$cartCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}