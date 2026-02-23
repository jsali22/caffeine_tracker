import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:caffeine_tracker/widgets/coffee_card.dart';
import 'package:caffeine_tracker/models/caffeine_drink.dart';

void main() {
  testWidgets('CoffeeCard displays correct information from model', (WidgetTester tester) async {
    const drink = CaffeineDrink(
      name: 'Test Coffee',
      icon: Icons.ac_unit,
      timestamp: '12:00 PM',
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CoffeeCard(drink: drink),
        ),
      ),
    );

    expect(find.text(drink.name), findsOneWidget);
    expect(find.text('Consumed at ${drink.timestamp}'), findsOneWidget);
    expect(find.byIcon(drink.icon), findsOneWidget);
  });
}
