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
        color: pokemon.types.first.color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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
                tag: pokemon.pokedexId,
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
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...pokemon.types
                      .map(
                        (type) => Padding(
                          padding: const EdgeInsets.only(bottom: 4.0),
                          child: PokemonTypeChip(type: type),
                        ),
                      )
                      ,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
