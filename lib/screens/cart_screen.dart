import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/shop_provider.dart';
import '../widgets/empty_cart_widget.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  String _formatPrice(double value) {
    if (value == value.roundToDouble()) {
      return '${value.toStringAsFixed(0)} ₴';
    }
    return '${value.toStringAsFixed(2)} ₴';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ShopProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Кошик'),
      ),
      body: provider.cartProducts.isEmpty
          ? const EmptyCartWidget()
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    children: provider.cartProducts.map((product) {
                      final quantity = provider.quantityFor(product.id);

                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Text(product.name),
                              const SizedBox(height: 8),
                              Text('Ціна: ${_formatPrice(product.finalPrice)}'),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    key: Key('minus_button_${product.id}'),
                                    onPressed: () {
                                      provider.decrementQuantity(product.id);
                                    },
                                    icon: const Icon(Icons.remove),
                                  ),
                                  Text(
                                    '$quantity',
                                    key: Key('quantity_text_${product.id}'),
                                  ),
                                  IconButton(
                                    key: Key('plus_button_${product.id}'),
                                    onPressed: () {
                                      provider.incrementQuantity(product.id);
                                    },
                                    icon: const Icon(Icons.add),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Total: ${_formatPrice(provider.total)}',
                        key: const Key('cart_total_text'),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        key: const Key('go_to_checkout_button'),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const CheckoutScreen(),
                            ),
                          );
                        },
                        child: const Text('Checkout'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}