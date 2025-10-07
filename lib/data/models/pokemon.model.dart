import 'pokemon_ref.model.dart';
import 'pokemon_stats.model.dart';
import 'pokemon_type.model.dart';

class Pokemon {
  final int id;
  final int pokedexId;
  final String name;
  final String image;
  final int generation;
  final PokemonStats stats;
  final List<PokemonType> types;
  final List<PokemonRef> evolutions;
  final PokemonRef? previousEvolution;

  Pokemon({
    required this.id,
    required this.pokedexId,
    required this.name,
    required this.image,
    required this.stats,
    required this.types,
    required this.generation,
    required this.evolutions,
    this.previousEvolution,
  });

  static List<Pokemon> mockList() => [
    Pokemon(
      id: 1,
      pokedexId: 1,
      name: 'Bulbizarre',
      image:
          "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/1.png",
      stats: PokemonStats.mock(),
      types: [
        PokemonType(name: 'Plante', image: ''),
        PokemonType(name: 'Poison', image: ''),
      ],
      generation: 1,
      evolutions: [],
      previousEvolution: null,
    ),
    Pokemon(
      id: 4,
      pokedexId: 4,
      name: 'Salamèche',
      image:
          "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/4.png",
      stats: PokemonStats.mock(),
      types: [PokemonType(name: 'Feu', image: '')],
      generation: 1,
      evolutions: [],
      previousEvolution: null,
    ),
    Pokemon(
      id: 7,
      pokedexId: 7,
      name: 'Carapuce',
      image:
          "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/7.png",
      stats: PokemonStats.mock(),
      types: [PokemonType(name: 'Eau', image: '')],
      generation: 1,
      evolutions: [],
      previousEvolution: null,
    ),
    Pokemon(
      id: 25,
      pokedexId: 25,
      name: 'Pikachu',
      image:
          "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/25.png",
      stats: PokemonStats.mock(),
      types: [PokemonType(name: 'Électrik', image: '')],
      generation: 1,
      evolutions: [],
      previousEvolution: null,
    ),
    Pokemon(
      id: 152,
      pokedexId: 152,
      name: 'Germignon',
      image:
          "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/152.png",
      stats: PokemonStats.mock(),
      types: [PokemonType(name: 'Plante', image: '')],
      generation: 2,
      evolutions: [],
      previousEvolution: null,
    ),
    Pokemon(
      id: 155,
      pokedexId: 155,
      name: 'Héricendre',
      image:
          "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/155.png",
      stats: PokemonStats.mock(),
      types: [PokemonType(name: 'Feu', image: '')],
      generation: 2,
      evolutions: [],
      previousEvolution: null,
    ),
    Pokemon(
      id: 158,
      pokedexId: 158,
      name: 'Kaiminus',
      image:
          "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/158.png",
      stats: PokemonStats.mock(),
      types: [PokemonType(name: 'Eau', image: '')],
      generation: 2,
      evolutions: [],
      previousEvolution: null,
    ),
    Pokemon(
      id: 252,
      pokedexId: 252,
      name: 'Arcko',
      image:
          "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/252.png",
      stats: PokemonStats.mock(),
      types: [PokemonType(name: 'Plante', image: '')],
      generation: 3,
      evolutions: [],
      previousEvolution: null,
    ),
    Pokemon(
      id: 390,
      pokedexId: 390,
      name: 'Ouisticram',
      image:
          "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/390.png",
      stats: PokemonStats.mock(),
      types: [PokemonType(name: 'Feu', image: '')],
      generation: 4,
      evolutions: [],
      previousEvolution: null,
    ),
    Pokemon(
      id: 495,
      pokedexId: 495,
      name: 'Vipélierre',
      image:
          "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/495.png",
      stats: PokemonStats.mock(),
      types: [PokemonType(name: 'Plante', image: '')],
      generation: 5,
      evolutions: [],
      previousEvolution: null,
    ),
    Pokemon(
      id: 650,
      pokedexId: 650,
      name: 'Marisson',
      image:
          "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/650.png",
      stats: PokemonStats.mock(),
      types: [PokemonType(name: 'Plante', image: '')],
      generation: 6,
      evolutions: [],
      previousEvolution: null,
    ),
    Pokemon(
      id: 722,
      pokedexId: 722,
      name: 'Brindibou',
      image:
          "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/722.png",
      stats: PokemonStats.mock(),
      types: [
        PokemonType(name: 'Plante', image: ''),
        PokemonType(name: 'Vol', image: ''),
      ],
      generation: 7,
      evolutions: [],
      previousEvolution: null,
    ),
    Pokemon(
      id: 810,
      pokedexId: 810,
      name: 'Ouistempo',
      image:
          "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/810.png",
      stats: PokemonStats.mock(),
      types: [PokemonType(name: 'Plante', image: '')],
      generation: 8,
      evolutions: [],
      previousEvolution: null,
    ),
  ];
}
