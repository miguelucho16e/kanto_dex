import 'package:flutter/material.dart';
import '../themes/app_theme.dart';

class TypesScreen extends StatelessWidget {
  const TypesScreen({super.key});

  final List<String> kantoTypes = const [
    'Normal', 'Fire', 'Water', 'Electric', 'Grass', 'Ice',
    'Fighting', 'Poison', 'Ground', 'Flying', 'Psychic',
    'Bug', 'Rock', 'Ghost', 'Dragon',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tipos de Kanto')),
      body: ListView.separated(
        padding: const EdgeInsets.all(14),
        itemCount: kantoTypes.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.darkSurface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  kantoTypes[index],
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const Icon(Icons.shield, color: AppTheme.accentTeal),
              ],
            ),
          );
        },
      ),
    );
  }
}