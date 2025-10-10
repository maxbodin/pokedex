import 'package:json_annotation/json_annotation.dart';

part 'pokemon_ref.model.g.dart';

@JsonSerializable()
class PokemonRef {
  final String name;
  final int pokedexId;

  PokemonRef({required this.name, required this.pokedexId});

  factory PokemonRef.fromJson(Map<String, dynamic> json) =>
      _$PokemonRefFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonRefToJson(this);
}
