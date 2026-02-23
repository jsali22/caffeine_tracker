import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:caffeine_tracker/widgets/coffee_card.dart';

void main() {
  testWidgets('CoffeeCard displays correct information', (WidgetTester tester) async {
    const name = 'Test Coffee';
    const icon = Icons.ac_unit;
    const timestamp = '12:00 PM';

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CoffeeCard(
            name: name,
            icon: icon,
            timestamp: timestamp,
          ),
        ),
      ),
    );

    expect(find.text(name), findsOneWidget);
    expect(find.text('Consumed at $timestamp'), findsOneWidget);
    expect(find.byIcon(icon), findsOneWidget);
  });
}
