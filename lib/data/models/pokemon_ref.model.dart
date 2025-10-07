class PokemonRef {
  final String name;
  final int pokedexId;

  PokemonRef({required this.name, required this.pokedexId});

  static PokemonRef mock() => PokemonRef(name: 'Buildozer', pokedexId: 1);
}
