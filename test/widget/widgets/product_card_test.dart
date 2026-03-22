import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pz122/models/product.dart';
import 'package:pz122/widgets/product_card.dart';

void main() {
  Future<void> pumpCard(
    WidgetTester tester, {
    required Product product,
    required void Function(int quantity) onAddToCart,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProductCard(
            product: product,
            onAddToCart: onAddToCart,
          ),
        ),
      ),
    );
  }

  group('ProductCard', () {
    testWidgets('shows discounted price when product has discount', (
      tester,
    ) async {
      await pumpCard(
        tester,
        product: const Product(
          id: 1,
          name: 'Телефон',
          price: 1000,
          discountPercent: 20,
          stock: 5,
          rating: 4,
        ),
        onAddToCart: (_) {},
      );

      expect(find.byKey(const Key('old_price_1')), findsOneWidget);
      expect(find.byKey(const Key('new_price_1')), findsOneWidget);
      expect(find.text('1000 ₴'), findsOneWidget);
      expect(find.text('800 ₴'), findsOneWidget);
    });

    testWidgets('Add to Cart button calls callback with quantity', (
      tester,
    ) async {
      int? quantity;

      await pumpCard(
        tester,
        product: const Product(
          id: 1,
          name: 'Телефон',
          price: 1000,
          discountPercent: 20,
          stock: 5,
          rating: 4,
        ),
        onAddToCart: (value) {
          quantity = value;
        },
      );

      await tester.tap(find.byKey(const Key('add_to_cart_1')));
      await tester.pump();

      expect(quantity, 1);
    });

    testWidgets('button is disabled when product is out of stock', (
      tester,
    ) async {
      await pumpCard(
        tester,
        product: const Product(
          id: 3,
          name: 'Клавіатура',
          price: 150,
          discountPercent: 10,
          stock: 0,
          rating: 3,
        ),
        onAddToCart: (_) {},
      );

      final button = tester.widget<ElevatedButton>(
        find.byKey(const Key('add_to_cart_3')),
      );

      expect(button.onPressed, isNull);
    });

    testWidgets('rating stars are displayed correctly', (tester) async {
      await pumpCard(
        tester,
        product: const Product(
          id: 1,
          name: 'Телефон',
          price: 1000,
          discountPercent: 20,
          stock: 5,
          rating: 4,
        ),
        onAddToCart: (_) {},
      );

      expect(find.byIcon(Icons.star), findsNWidgets(4));
      expect(find.byIcon(Icons.star_border), findsOneWidget);
    });
  });
}