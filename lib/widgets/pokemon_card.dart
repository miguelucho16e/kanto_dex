import 'package:flutter/material.dart';
import '../models/pokemon_model.dart';
import '../themes/app_theme.dart';

class PokemonCard extends StatelessWidget {
  final PokemonModel pokemon;
  final VoidCallback onTap;

  const PokemonCard({
    super.key,
    required this.pokemon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppTheme.darkSurface,
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        leading: Image.network(
          pokemon.imageUrl,
          width: 58,
          height: 58,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const Icon(
            Icons.catching_pokemon,
            size: 42,
            color: AppTheme.primaryRed,
          ),
        ),
        title: Text(
          pokemon.capitalizedName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
            color: AppTheme.lightText,
          ),
        ),
        subtitle: Text(
          'Tipos: ${pokemon.types.join(', ')}',
          style: const TextStyle(color: Colors.white70),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: AppTheme.secondaryYellow.withOpacity(0.18),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            pokemon.formattedId,
            style: const TextStyle(
              color: AppTheme.secondaryYellow,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}