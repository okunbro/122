import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/shop_provider.dart';
import '../widgets/checkout_form.dart';
import 'success_screen.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Оформлення'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: CheckoutForm(
          onPlaceOrder: () {
            context.read<ShopProvider>().clearCart();
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => const SuccessScreen(),
              ),
            );
          },
        ),
      ),
    );
  }
}