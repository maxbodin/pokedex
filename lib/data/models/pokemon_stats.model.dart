import 'package:json_annotation/json_annotation.dart';

part 'pokemon_stats.model.g.dart';

@JsonSerializable()
class PokemonStats {
  @JsonKey(name: 'HP')
  final int hp;
  final int attack;
  final int defense;
  @JsonKey(name: 'special_attack')
  final int specialAttack;
  @JsonKey(name: 'special_defense')
  final int specialDefense;
  final int speed;

  PokemonStats({
    required this.hp,
    required this.attack,
    required this.defense,
    required this.specialAttack,
    required this.specialDefense,
    required this.speed,
  });

  factory PokemonStats.fromJson(Map<String, dynamic> json) =>
      _$PokemonStatsFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonStatsToJson(this);
}
