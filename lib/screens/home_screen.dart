import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/pokemon_provider.dart';
import '../routes/app_routes.dart';
import '../themes/app_theme.dart';
import '../widgets/pokemon_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<PokemonProvider>().fetchKantoPokemons(limit: 30);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PokemonProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Text(
              'Kanto',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: AppTheme.lightText,
              ),
            ),
            Text(
              'DEX',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: AppTheme.primaryRed,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Tipos de Kanto',
            icon: const Icon(Icons.grid_view_rounded, color: AppTheme.lightText),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.types),
          ),
          IconButton(
            tooltip: 'Desarrolladores',
            icon: const Icon(Icons.person_outline, color: AppTheme.secondaryYellow),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.info),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              onChanged: provider.updateSearch,
              style: const TextStyle(color: AppTheme.lightText),
              decoration: InputDecoration(
                hintText: 'Buscar por nombre o #ID...',
                hintStyle: const TextStyle(color: AppTheme.mutedText, fontSize: 14),
                prefixIcon: const Icon(Icons.search, color: AppTheme.mutedText),
                filled: true,
                fillColor: AppTheme.darkSurface,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppTheme.borderSubtle),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppTheme.primaryRed),
                ),
              ),
            ),
          ),
          Expanded(
            child: provider.isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: AppTheme.primaryRed),
                  )
                : provider.error != null
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                provider.error!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: AppTheme.mutedText),
                              ),
                              const SizedBox(height: 12),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.primaryRed,
                                  foregroundColor: AppTheme.lightText,
                                ),
                                onPressed: () =>
                                    provider.fetchKantoPokemons(limit: 30),
                                child: const Text('Reintentar'),
                              ),
                            ],
                          ),
                        ),
                      )
                    : provider.pokemons.isEmpty
                        ? const Center(
                            child: Text(
                              'No se encontraron Pokémon',
                              style: TextStyle(color: AppTheme.mutedText),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.only(bottom: 16),
                            itemCount: provider.pokemons.length,
                            itemBuilder: (context, index) {
                              final pokemon = provider.pokemons[index];
                              return PokemonCard(
                                pokemon: pokemon,
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  AppRoutes.details,
                                  arguments: pokemon,
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}