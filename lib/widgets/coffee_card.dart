import 'package:flutter/material.dart';

class CoffeeCard extends StatelessWidget {
  final String name;
  final IconData icon;
  final String timestamp;

  const CoffeeCard({
    super.key,
    required this.name,
    required this.icon,
    required this.timestamp,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        leading: Icon(icon, size: 40, color: Colors.brown),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text('Consumed at $timestamp'),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
