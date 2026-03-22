import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/shop_provider.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ShopProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Магазин'),
        actions: [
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
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        children: provider.products
            .map(
              (product) => Padding(
                padding: const EdgeInsets.all(8),
                child: ProductCard(
                  product: product,
                  onAddToCart: (quantity) {
                    provider.addToCart(product, quantity);
                  },
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}