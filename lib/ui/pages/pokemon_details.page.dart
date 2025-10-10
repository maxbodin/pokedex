import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pokedex_app/data/models/pokemon_type.model.dart';
import 'package:pokedex_app/ui/widgets/pokemon_resistance_bubble.widget.dart';
import 'package:pokedex_app/ui/widgets/pokemon_type_bubble.widget.dart';
import 'package:pokedex_app/ui/widgets/stat_row.widget.dart';

import '../../data/api/pokemon.service.dart';
import '../../data/models/pokemon.model.dart';
import '../../data/models/pokemon_ref.model.dart';

class PokemonDetailsPage extends StatelessWidget {
  final Pokemon pokemon;
  static final PokemonService _pokemonService = PokemonService();

  const PokemonDetailsPage({super.key, required this.pokemon});

  void _onEvolutionTapped(BuildContext context, PokemonRef evolution) async {
    // Show a loading dialog.
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const Center(child: CircularProgressIndicator());
      },
    );

    try {
      // Fetch the full Pokemon details.
      final newPokemon = await _pokemonService.getPokemonById(evolution.pokedexId);

      // Pop the loading dialog.
      Navigator.of(context, rootNavigator: true).pop();

      // Navigate to the new details page, replacing the current one for a cleaner stack.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PokemonDetailsPage(pokemon: newPokemon),
        ),
      );
    } catch (e) {
      // Pop the loading dialog in case of an error.
      Navigator.of(context, rootNavigator: true).pop();

      // Show an error message.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load Pokémon: ${e.toString()}')),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final primaryColor = pokemon.apiTypes.first.color;

    final List<Color> gradientColors;
    if (pokemon.apiTypes.length > 1) {
      gradientColors = [pokemon.apiTypes[0].color, pokemon.apiTypes[1].color];
    } else {
      // Use the primary color twice for a solid fill if only one type exists.
      gradientColors = [primaryColor, primaryColor.withOpacity(0.7)];
    }

    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          _buildTopSection(context),
          Positioned.fill(
            top: screenHeight * 0.4,
            child: _buildContentCard(context, primaryColor),
          ),
          Positioned(
            top: screenHeight * 0.13,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Floating Pokemon Image
          Positioned(
            top: screenHeight * 0.15,
            child: SizedBox(
              height: 250,
              width: 250,
              child: Hero(
                tag: pokemon.id,
                child: CachedNetworkImage(
                  imageUrl: pokemon.image,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopSection(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  IconButton(
                    icon: const Icon(Icons.favorite_border, color: Colors.white, size: 30),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                pokemon.name,
                style: const TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [Shadow(blurRadius: 2.0, color: Colors.black26)]
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: pokemon.apiTypes
                        .map((type) => Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: PokemonTypeBubble(type: type),
                    ))
                        .toList(),
                  ),
                  Text(
                    '#${pokemon.pokedexId.toString().padLeft(3, '0')}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContentCard(BuildContext context, Color primaryColor) {
    return Container(
      padding: const EdgeInsets.only(top: 20.0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSectionHeader("About", primaryColor),
              _buildAboutSection(),
              const SizedBox(height: 24),

              _buildSectionHeader("Base Stats", primaryColor),
              _buildStatsSection(primaryColor),
              const SizedBox(height: 24),

              _buildSectionHeader("Evolutions", primaryColor),
              _buildEvolutionsSection(context),
              const SizedBox(height: 24),

              _buildSectionHeader("Resistances", primaryColor),
              _buildResistancesSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  Widget _buildAboutSection() {
    return _buildInfoRow('Génération', pokemon.apiGeneration.toString());
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(Color color) {
    final stats = pokemon.stats;
    return Column(
      children: [
        StatRow(label: 'PV', value: stats.hp, color: color),
        StatRow(label: 'Attaque', value: stats.attack, color: color),
        StatRow(label: 'Défense', value: stats.defense, color: color),
        StatRow(label: 'Atq. Spé.', value: stats.specialAttack, color: color),
        StatRow(label: 'Déf. Spé.', value: stats.specialDefense, color: color),
        StatRow(label: 'Vitesse', value: stats.speed, color: color),
      ],
    );
  }

  Widget _buildEvolutionsSection(BuildContext context) {
    if (pokemon.apiPreEvolution == null && pokemon.apiEvolutions.isEmpty) {
      return const Center(child: Text("Ce Pokémon n'a pas d'évolution."));
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (pokemon.apiPreEvolution != null) ...[
          _buildEvolution(context, pokemon.apiPreEvolution!),
          const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 20),
        ],
        _buildEvolution(
          context,
          PokemonRef(name: pokemon.name, pokedexId: pokemon.pokedexId),
          isCurrent: true,
        ),
        if (pokemon.apiEvolutions.isNotEmpty) ...[
          const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 20),
          _buildEvolution(context, pokemon.apiEvolutions.first),
        ],
      ],
    );
  }

  Widget _buildEvolution(BuildContext context, PokemonRef evolution, {bool isCurrent = false}) {
    final spriteUrl =
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/${evolution.pokedexId}.png';

    return GestureDetector(
      onTap: isCurrent ? null : () => _onEvolutionTapped(context, evolution),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCurrent ? Colors.grey.shade200 : Colors.transparent,
              border: isCurrent ? Border.all(color: Colors.grey.shade400, width: 2) : null,
            ),
            child: Image.network(
              spriteUrl,
              height: 80,
              filterQuality: FilterQuality.none,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            evolution.name,
            style: TextStyle(
              fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResistancesSection() {
    return Wrap(
      spacing: 10.0,
      runSpacing: 10.0,
      children: pokemon.apiResistances
          .map((res) => PokemonResistanceBubble(resistance: res))
          .toList(),
    );
  }
}