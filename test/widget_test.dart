import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sovork_orders/main.dart';

void main() {
  testWidgets('Switches tabs and opens order details with order data',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SovorkOrdersApp());
    await tester.pumpAndSettle();

    expect(find.text('Текущие заказы'), findsOneWidget);
    expect(find.text('Автокран, 16 тонн'), findsOneWidget);

    // Switch to Planned tab
    await tester.tap(find.text('Плановые'));
    await tester.pumpAndSettle();
    expect(find.text('Манипулятор, борт 10 тонн'), findsOneWidget);

    // Switch back to Current and open details
    await tester.tap(find.text('Текущие заказы'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilledButton, 'Детали заказа').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Информация о стоимости'), findsOneWidget);
    expect(find.text('13 000 ₽'), findsOneWidget);

    // Confirm returns to orders screen
    await tester.tap(find.textContaining('Подтвердить заказ'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Текущие заказы'), findsOneWidget);
  });
}
