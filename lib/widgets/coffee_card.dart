import 'package:flutter/material.dart';
import 'package:caffeine_tracker/models/caffeine_drink.dart';

class CoffeeCard extends StatelessWidget {
  final CaffeineDrink drink;

  const CoffeeCard({
    super.key,
    required this.drink,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        leading: Icon(drink.icon, size: 40, color: Colors.brown),
        title: Text(
          drink.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text('Consumed at ${drink.timestamp}'),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
