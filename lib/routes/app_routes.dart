import 'package:flutter/material.dart';
import '../models/pokemon_model.dart';
import '../screens/details_screen.dart';
import '../screens/home_screen.dart';
import '../screens/info_screen.dart';
import '../screens/types_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String details = '/details';
  static const String info = '/info';
  static const String types = '/types';

  static Map<String, WidgetBuilder> get routes => {
        home: (context) => const HomeScreen(),
        info: (context) => const InfoScreen(),
        types: (context) => const TypesScreen(),
      };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == details) {
      final pokemon = settings.arguments as PokemonModel;
      return MaterialPageRoute(
        builder: (context) => DetailsScreen(pokemon: pokemon),
      );
    }
    return null;
  }
}