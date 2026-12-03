class PokemonModel {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> types;
  final int height;
  final int weight;
  final Map<String, int> stats;

  PokemonModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.types,
    required this.height,
    required this.weight,
    required this.stats,
  });

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    final List<String> parsedTypes = (json['types'] as List)
        .map((t) => t['type']['name'].toString())
        .toList();

    final Map<String, int> parsedStats = {};
    for (var s in (json['stats'] as List)) {
      parsedStats[s['stat']['name'].toString()] = s['base_stat'] as int;
    }

    final artwork = json['sprites']?['other']?['official-artwork']?['front_default'];
    final fallbackSprite = json['sprites']?['front_default'] ?? '';

    return PokemonModel(
      id: json['id'] as int,
      name: json['name'].toString(),
      imageUrl: (artwork ?? fallbackSprite).toString(),
      types: parsedTypes,
      height: json['height'] as int,
      weight: json['weight'] as int,
      stats: parsedStats,
    );
  }

  String get formattedId => '#${id.toString().padLeft(3, '0')}';
  String get capitalizedName =>
      name.isEmpty ? name : '${name[0].toUpperCase()}${name.substring(1)}';
}