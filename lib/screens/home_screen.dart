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
        title: const Text(
          'KantoDex',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Tipos de Kanto',
            icon: const Icon(Icons.category),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.types),
          ),
          IconButton(
            tooltip: 'Desarrollador',
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.info),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: TextField(
              onChanged: provider.updateSearch,
              style: const TextStyle(color: AppTheme.lightText),
              decoration: InputDecoration(
                hintText: 'Buscar por nombre o #ID...',
                prefixIcon: const Icon(Icons.search, color: AppTheme.secondaryYellow),
                filled: true,
                fillColor: AppTheme.darkSurface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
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
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(provider.error!),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () => provider.fetchKantoPokemons(limit: 30),
                              child: const Text('Reintentar'),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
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