import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../data/models/pokemon.model.dart';
import '../../data/models/pokemon_type.model.dart';
import '../widgets/pokemon_type_bubble.widget.dart';
import '../widgets/stat_row.widget.dart';

class PokemonDetailsPage extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonDetailsPage({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: pokemon.apiTypes.first.color),
          SafeArea(
            child: Column(
              children: [
                AppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.favorite_border,
                        color: Colors.white,
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
                SizedBox(
                  height: 200,
                  child: CachedNetworkImage(
                    imageUrl: pokemon.image,
                    placeholder: (context, url) =>
                        const CircularProgressIndicator(),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                ),
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                pokemon.name,
                                style: const TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '#${pokemon.pokedexId.toString().padLeft(3, '0')}',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: pokemon.apiTypes
                                .map(
                                  (type) => Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: PokemonTypeBubble(type: type),
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Statistiques',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          StatRow(
                            label: 'PV',
                            value: pokemon.stats.hp,
                            color: pokemon.apiTypes.first.color,
                          ),
                          StatRow(
                            label: 'Attaque',
                            value: pokemon.stats.attack,
                            color: pokemon.apiTypes.first.color,
                          ),
                          StatRow(
                            label: 'Défense',
                            value: pokemon.stats.defense,
                            color: pokemon.apiTypes.first.color,
                          ),
                          StatRow(
                            label: 'Atq. spé.',
                            value: pokemon.stats.specialAttack,
                            color: pokemon.apiTypes.first.color,
                          ),
                          StatRow(
                            label: 'Déf. spé.',
                            value: pokemon.stats.specialDefense,
                            color: pokemon.apiTypes.first.color,
                          ),
                          StatRow(
                            label: 'Vitesse',
                            value: pokemon.stats.speed,
                            color: pokemon.apiTypes.first.color,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Évolutions',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: pokemon.apiEvolutions
                                .map(
                                  (evolution) => Text(
                                    '${evolution.name} #${evolution.pokedexId.toString().padLeft(3, '0')}',
                                    style: const TextStyle(fontSize: 18),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
