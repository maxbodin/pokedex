import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../data/models/pokemon.model.dart';
import '../../data/models/pokemon_type.model.dart';
import '../pages/pokemon_details.page.dart';
import 'pokemon_type_chip.widget.dart';

class PokemonCard extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonCard({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    // Determine the colors for the gradient.
    final List<Color> gradientColors;

    if (pokemon.apiTypes.length > 1) {
      // If there are 2 or more types, use the first two.
      gradientColors = [
        pokemon.apiTypes[0].color,
        pokemon.apiTypes[1].color,
      ];
    } else if (pokemon.apiTypes.isNotEmpty) {
      // If there is only 1 type, create a solid fill by using the same color twice.
      gradientColors = [
        pokemon.apiTypes[0].color,
        pokemon.apiTypes[0].color.withOpacity(0.7),
      ];
    } else {
      // Fallback for pokemons with no types.
      gradientColors = [Colors.grey, Colors.blueGrey];
    }

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PokemonDetailsPage(pokemon: pokemon),
          ),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradientColors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 8,
                right: 8,
                child: Text(
                  '#${pokemon.pokedexId.toString().padLeft(3, '0')}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white.withOpacity(0.5),
                  ),
                ),
              ),
              Positioned(
                bottom: -10,
                right: -10,
                child: Hero(
                  tag: pokemon.id,
                  child: CachedNetworkImage(
                    imageUrl: pokemon.image,
                    width: 100,
                    height: 100,
                    placeholder: (context, url) => Container(),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pokemon.name,
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [Shadow(blurRadius: 2.0, color: Colors.black26)]
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...pokemon.apiTypes.map(
                          (type) => Padding(
                        padding: const EdgeInsets.only(bottom: 4.0),
                        child: PokemonTypeChip(type: type),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}