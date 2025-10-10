import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pokemon_type.model.g.dart';

@JsonSerializable()
class PokemonType {
  final String name;
  final String image;

  PokemonType({required this.name, required this.image});

  factory PokemonType.fromJson(Map<String, dynamic> json) =>
      _$PokemonTypeFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonTypeToJson(this);

  static List<PokemonType> get allTypes => [
    PokemonType(name: 'Normal', image: 'assets/images/normal.png'),
    PokemonType(name: 'Combat', image: 'assets/images/fighting.png'),
    PokemonType(name: 'Vol', image: 'assets/images/flying.png'),
    PokemonType(name: 'Poison', image: 'assets/images/poison.png'),
    PokemonType(name: 'Sol', image: 'assets/images/ground.png'),
    PokemonType(name: 'Roche', image: 'assets/images/rock.png'),
    PokemonType(name: 'Insecte', image: 'assets/images/bug.png'),
    PokemonType(name: 'Spectre', image: 'assets/images/ghost.png'),
    PokemonType(name: 'Acier', image: 'assets/images/steel.png'),
    PokemonType(name: 'Feu', image: 'assets/images/fire.png'),
    PokemonType(name: 'Eau', image: 'assets/images/water.png'),
    PokemonType(name: 'Plante', image: 'assets/images/grass.png'),
  ];

  static PokemonType mock() =>
      PokemonType(name: 'Fire', image: 'assets/images/fire.png');
}

extension PokemonTypeColor on PokemonType {
  Color get color {
    switch (name.toLowerCase()) {
      case 'normal':
        return const Color(0xFFA8A77A);
      case 'feu':
      case 'fire':
        return const Color(0xFFEE8130);
      case 'eau':
      case 'water':
        return const Color(0xFF6390F0);
      case 'plante':
      case 'grass':
        return const Color(0xFF7AC74C);
      case 'électrik':
        return const Color(0xFFF7D02C);
      case 'glace':
        return const Color(0xFF96D9D6);
      case 'combat':
      case 'fighting':
        return const Color(0xFFC22E28);
      case 'poison':
        return const Color(0xFFA33EA1);
      case 'sol':
      case 'ground':
        return const Color(0xFFE2BF65);
      case 'vol':
      case 'flying':
        return const Color(0xFFA98FF3);
      case 'psy':
        return const Color(0xFFF95587);
      case 'insecte':
      case 'bug':
        return const Color(0xFFA6B91A);
      case 'roche':
      case 'rock':
        return const Color(0xFFB6A136);
      case 'spectre':
      case 'ghost':
        return const Color(0xFF735797);
      case 'dragon':
        return const Color(0xFF6F35FC);
      case 'acier':
      case 'steel':
        return const Color(0xFFB7B7CE);
      case 'ténèbres':
        return const Color(0xFF705746);
      case 'fée':
        return const Color(0xFFD685AD);
      default:
        return Colors.grey;
    }
  }
}
