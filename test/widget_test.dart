import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:caffeine_tracker/main.dart';

void main() {
  testWidgets('Caffeine Log UI test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CaffeineLogApp());

    // Verify that our app bar title is correct.
    expect(find.text('Caffeine Log'), findsOneWidget);

    // Verify that the hardcoded coffee cards are present.
    expect(find.text('K-cup'), findsOneWidget);
    expect(find.text('Espresso'), findsOneWidget);
    expect(find.text('Mocha'), findsOneWidget);

    // Verify timestamps are shown.
    expect(find.text('Consumed at 8:00 AM'), findsOneWidget);
    expect(find.text('Consumed at 10:30 AM'), findsOneWidget);
    expect(find.text('Consumed at 2:15 PM'), findsOneWidget);

    // Verify icons are present (we use ListTile with icons).
    expect(find.byIcon(Icons.coffee), findsOneWidget);
    expect(find.byIcon(Icons.local_cafe), findsOneWidget);
    expect(find.byIcon(Icons.emoji_food_beverage), findsOneWidget);
  });
}
