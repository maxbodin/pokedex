class PokemonStats {
  final int hp;
  final int attack;
  final int defense;
  final int special_attack;
  final int special_defense;
  final int speed;

  PokemonStats({
    required this.hp,
    required this.attack,
    required this.defense,
    required this.special_attack,
    required this.special_defense,
    required this.speed,
  });

  static PokemonStats mock() => PokemonStats(
    hp: 50,
    attack: 55,
    defense: 45,
    special_attack: 60,
    special_defense: 50,
    speed: 65,
  );
}
