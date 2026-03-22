import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pz122/widgets/checkout_form.dart';

void main() {
  Future<void> pumpForm(
    WidgetTester tester, {
    required VoidCallback onPlaceOrder,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CheckoutForm(
            onPlaceOrder: onPlaceOrder,
          ),
        ),
      ),
    );
  }

  group('CheckoutForm', () {
    testWidgets('Place Order button is disabled initially', (tester) async {
      await pumpForm(
        tester,
        onPlaceOrder: () {},
      );

      final button = tester.widget<ElevatedButton>(
        find.byKey(const Key('place_order_button')),
      );

      expect(button.onPressed, isNull);
    });

    testWidgets('phone field validates format', (tester) async {
      await pumpForm(
        tester,
        onPlaceOrder: () {},
      );

      await tester.enterText(find.byKey(const Key('name_field')), 'Іван');
      await tester.enterText(find.byKey(const Key('phone_field')), '123');
      await tester.enterText(
        find.byKey(const Key('address_field')),
        'вул. Шевченка 123',
      );
      await tester.pump();

      expect(find.text('Невірний формат телефону'), findsOneWidget);
    });

    testWidgets('address must contain at least 10 characters', (tester) async {
      await pumpForm(
        tester,
        onPlaceOrder: () {},
      );

      await tester.enterText(find.byKey(const Key('name_field')), 'Іван');
      await tester.enterText(
        find.byKey(const Key('phone_field')),
        '+380991112233',
      );
      await tester.enterText(find.byKey(const Key('address_field')), 'Київ');
      await tester.pump();

      expect(
        find.text('Адреса має містити мінімум 10 символів'),
        findsOneWidget,
      );
    });

    testWidgets('valid form enables button and submits', (tester) async {
      bool submitted = false;

      await pumpForm(
        tester,
        onPlaceOrder: () {
          submitted = true;
        },
      );

      await tester.enterText(find.byKey(const Key('name_field')), 'Іван');
      await tester.enterText(
        find.byKey(const Key('phone_field')),
        '+380991112233',
      );
      await tester.enterText(
        find.byKey(const Key('address_field')),
        'вул. Шевченка 123',
      );
      await tester.pump();

      final button = tester.widget<ElevatedButton>(
        find.byKey(const Key('place_order_button')),
      );

      expect(button.onPressed, isNotNull);

      await tester.tap(find.byKey(const Key('place_order_button')));
      await tester.pump();

      expect(submitted, isTrue);
    });
  });
}