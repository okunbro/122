import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart_item.dart';
import '../services/cart_service.dart';
import '../widgets/empty_cart_widget.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isEmpty = context.select<CartService, bool>(
      (service) => service.cartItems.isEmpty,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Кошик'),
      ),
      body: isEmpty
          ? const EmptyCartWidget()
          : const Column(
              children: [
                Expanded(child: _CartItemsList()),
                _CartFooter(),
              ],
            ),
    );
  }
}

class _CartItemsList extends StatelessWidget {
  const _CartItemsList();

  String _formatPrice(double value) {
    if (value == value.roundToDouble()) {
      return '${value.toStringAsFixed(0)} ₴';
    }

    return '${value.toStringAsFixed(2)} ₴';
  }

  @override
  Widget build(BuildContext context) {
    final items = context.select<CartService, List<CartItem>>(
      (service) => service.cartItems,
    );

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Text(item.product.name),
                const SizedBox(height: 8),
                Text('Ціна: ${_formatPrice(item.product.finalPrice)}'),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      key: Key('minus_button_${item.product.id}'),
                      onPressed: () {
                        context
                            .read<CartService>()
                            .decrementQuantity(item.product.id);
                      },
                      icon: const Icon(Icons.remove),
                    ),
                    Text(
                      '${item.quantity}',
                      key: Key('quantity_text_${item.product.id}'),
                    ),
                    IconButton(
                      key: Key('plus_button_${item.product.id}'),
                      onPressed: () {
                        context
                            .read<CartService>()
                            .incrementQuantity(item.product.id);
                      },
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CartFooter extends StatelessWidget {
  const _CartFooter();

  String _formatPrice(double value) {
    if (value == value.roundToDouble()) {
      return '${value.toStringAsFixed(0)} ₴';
    }

    return '${value.toStringAsFixed(2)} ₴';
  }

  @override
  Widget build(BuildContext context) {
    final total = context.select<CartService, double>(
      (service) => service.total,
    );

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            'Total: ${_formatPrice(total)}',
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
    );
  }
}