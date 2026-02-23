import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:caffeine_tracker/models/caffeine_drink.dart';

void main() {
  test('CaffeineDrink model properties are correctly assigned', () {
    const name = 'Test Drink';
    const icon = Icons.coffee;
    const timestamp = '10:00 AM';

    const drink = CaffeineDrink(
      name: name,
      icon: icon,
      timestamp: timestamp,
    );

    expect(drink.name, name);
    expect(drink.icon, icon);
    expect(drink.timestamp, timestamp);
  });
}
