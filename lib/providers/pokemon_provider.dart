import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/pokemon_model.dart';

class PokemonProvider extends ChangeNotifier {
  List<PokemonModel> _pokemons = [];
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';

  List<PokemonModel> get pokemons {
    if (_searchQuery.trim().isEmpty) return _pokemons;
    final q = _searchQuery.toLowerCase().trim();
    return _pokemons.where((p) {
      return p.name.toLowerCase().contains(q) ||
          p.id.toString() == q ||
          p.formattedId.toLowerCase().contains(q);
    }).toList();
  }

  bool get isLoading => _isLoading;
  String? get error => _error;

  void updateSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> fetchKantoPokemons({int limit = 30}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final listRes = await http
          .get(Uri.parse('https://pokeapi.co/api/v2/pokemon?limit=$limit&offset=0'));

      if (listRes.statusCode != 200) {
        throw Exception('Error al cargar la lista de PokéAPI');
      }

      final List results = jsonDecode(listRes.body)['results'];
      final List<PokemonModel> loaded = [];

      // Carga simple por lotes para evitar saturar la red en emuladores o datos móviles
      for (var item in results) {
        final detailRes = await http.get(Uri.parse(item['url']));
        if (detailRes.statusCode == 200) {
          loaded.add(PokemonModel.fromJson(jsonDecode(detailRes.body)));
        }
      }

      _pokemons = loaded;
    } catch (e) {
      _error = 'No se pudo conectar con PokéAPI. Revisa tu conexión.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}