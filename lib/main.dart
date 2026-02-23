import 'package:flutter/material.dart';
import 'package:caffeine_tracker/widgets/coffee_card.dart';
import 'package:caffeine_tracker/models/caffeine_drink.dart';

void main() {
  runApp(const CaffeineLogApp());
}

class CaffeineLogApp extends StatelessWidget {
  const CaffeineLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CaffeineLog',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const CaffeineLogHomePage(),
    );
  }
}

class CaffeineLogHomePage extends StatelessWidget {
  const CaffeineLogHomePage({super.key});

  static const List<CaffeineDrink> _hardcodedDrinks = [
    CaffeineDrink(
      name: 'K-cup',
      icon: Icons.coffee,
      timestamp: '8:00 AM',
    ),
    CaffeineDrink(
      name: 'Espresso',
      icon: Icons.local_cafe,
      timestamp: '10:30 AM',
    ),
    CaffeineDrink(
      name: 'Mocha',
      icon: Icons.emoji_food_beverage,
      timestamp: '2:15 PM',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Caffeine Log'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: _hardcodedDrinks.length,
        itemBuilder: (context, index) {
          return CoffeeCard(drink: _hardcodedDrinks[index]);
        },
      ),
    );
  }
}
