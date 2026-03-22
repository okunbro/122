import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:pz122/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('App Integration Tests', () {
    testWidgets('complete store flow', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      expect(find.text('Телефон'), findsOneWidget);

      await tester.tap(find.byKey(const Key('add_to_cart_1')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('open_cart_button')));
      await tester.pumpAndSettle();

      expect(find.text('Total: 800 ₴'), findsOneWidget);

      await tester.tap(find.byKey(const Key('plus_button_1')));
      await tester.pumpAndSettle();

      expect(find.text('Total: 1600 ₴'), findsOneWidget);

      await tester.tap(find.byKey(const Key('go_to_checkout_button')));
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('name_field')), 'Іван');
      await tester.enterText(
        find.byKey(const Key('phone_field')),
        '+380991112233',
      );
      await tester.enterText(
        find.byKey(const Key('address_field')),
        'вул. Шевченка 123',
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('place_order_button')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('success_text')), findsOneWidget);
      expect(find.text('Order placed successfully'), findsOneWidget);
    });
  });
}