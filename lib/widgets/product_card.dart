import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final void Function(int quantity) onAddToCart;

  const ProductCard({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  String _formatPrice(double value) {
    if (value == value.roundToDouble()) {
      return '${value.toStringAsFixed(0)} ₴';
    }
    return '${value.toStringAsFixed(2)} ₴';
  }

  @override
  Widget build(BuildContext context) {
    final isAvailable = product.stock > 0;

    return Card(
      key: Key('product_card_${product.id}'),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              product.name,
              key: Key('product_name_${product.id}'),
              textAlign: TextAlign.center,
            ),
            Column(
              children: [
                if (product.discountPercent > 0) ...[
                  Text(
                    _formatPrice(product.price),
                    key: Key('old_price_${product.id}'),
                  ),
                  Text(
                    _formatPrice(product.finalPrice),
                    key: Key('new_price_${product.id}'),
                  ),
                ] else
                  Text(
                    _formatPrice(product.price),
                    key: Key('price_${product.id}'),
                  ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                5,
                (index) => Icon(
                  index < product.rating ? Icons.star : Icons.star_border,
                ),
              ),
            ),
            ElevatedButton(
              key: Key('add_to_cart_${product.id}'),
              onPressed: isAvailable ? () => onAddToCart(1) : null,
              child: const Text('Add to Cart'),
            ),
          ],
        ),
      ),
    );
  }
}