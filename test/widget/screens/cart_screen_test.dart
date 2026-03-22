import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:pz122/providers/shop_provider.dart';
import 'package:pz122/screens/cart_screen.dart';
import 'package:pz122/widgets/empty_cart_widget.dart';

void main() {
  Widget buildScreen(ShopProvider provider) {
    return ChangeNotifierProvider<ShopProvider>.value(
      value: provider,
      child: const MaterialApp(
        home: CartScreen(),
      ),
    );
  }

  group('CartScreen', () {
    testWidgets('shows EmptyCartWidget when cart is empty', (tester) async {
      final provider = ShopProvider();

      await tester.pumpWidget(buildScreen(provider));

      expect(find.byType(EmptyCartWidget), findsOneWidget);
      expect(find.text('Кошик порожній'), findsOneWidget);
    });

    testWidgets('shows product with quantity and price', (tester) async {
      final provider = ShopProvider();
      provider.addToCart(provider.products.first, 1);

      await tester.pumpWidget(buildScreen(provider));

      expect(find.text('Телефон'), findsOneWidget);
      expect(find.text('Ціна: 800 ₴'), findsOneWidget);
      expect(find.byKey(const Key('quantity_text_1')), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
    });

    testWidgets('plus button changes quantity and total', (tester) async {
      final provider = ShopProvider();
      provider.addToCart(provider.products.first, 1);

      await tester.pumpWidget(buildScreen(provider));

      expect(find.text('Total: 800 ₴'), findsOneWidget);

      await tester.tap(find.byKey(const Key('plus_button_1')));
      await tester.pump();

      expect(find.text('2'), findsOneWidget);
      expect(find.text('Total: 1600 ₴'), findsOneWidget);
    });

    testWidgets('quantity cannot be less than 1', (tester) async {
      final provider = ShopProvider();
      provider.addToCart(provider.products.first, 1);

      await tester.pumpWidget(buildScreen(provider));

      await tester.tap(find.byKey(const Key('minus_button_1')));
      await tester.pump();

      expect(find.text('1'), findsOneWidget);
      expect(find.text('Total: 800 ₴'), findsOneWidget);
    });
  });
}