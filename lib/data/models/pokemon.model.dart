import 'package:json_annotation/json_annotation.dart';
import 'package:pokedex_app/data/models/pokemon_resistance.model.dart';

import 'pokemon_ref.model.dart';
import 'pokemon_stats.model.dart';
import 'pokemon_type.model.dart';

part 'pokemon.model.g.dart';

@JsonSerializable()
class Pokemon {
  final int id;
  final int pokedexId;
  final String name;
  final String image;
  final String sprite;
  final int apiGeneration;
  final PokemonStats stats;
  final List<PokemonType> apiTypes;
  final List<PokemonResistance> apiResistances;
  final List<PokemonRef> apiEvolutions;
  final PokemonRef? apiPreEvolution;

  Pokemon({
    required this.id,
    required this.pokedexId,
    required this.name,
    required this.image,
    required this.sprite,
    required this.stats,
    required this.apiTypes,
    required this.apiGeneration,
    required this.apiResistances,
    required this.apiEvolutions,
    this.apiPreEvolution,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    final preEvolutionData = json['apiPreEvolution'];

    // Handle the case where apiPreEvolution is the string "none".
    // We replace it with null so the parser doesn't crash.
    if (preEvolutionData is String && preEvolutionData == 'none') {
      json['apiPreEvolution'] = null;
    }
    // Handle the case where it's an object but has a typo ('pokedexIdd').
    else if (preEvolutionData is Map) {
      final preEvoMap = preEvolutionData as Map<String, dynamic>;
      if (preEvoMap.containsKey('pokedexIdd')) {
        preEvoMap['pokedexId'] = preEvoMap.remove('pokedexIdd');
      }
    }

    return _$PokemonFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PokemonToJson(this);
}
