import 'package:flutter/material.dart';
import 'package:pokedex_app/ui/pages/pokemon_guess.page.dart';
import 'package:pokedex_app/ui/widgets/pokemon_card.widget.dart';

import '../../data/api/pokemon.service.dart';
import '../../data/models/pokemon.model.dart';
import '../modals/pokemon_generation.dialog.dart';
import '../modals/pokemon_types.dialog.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Pokemon>> _pokemonFuture;
  final PokemonService _pokemonService = PokemonService();

  List<Pokemon> _allPokemonsForGame = [];

  @override
  void initState() {
    super.initState();
    _fetchAndSetInitialPokemon();
  }

  void _fetchAndSetInitialPokemon() {
    setState(() {
      _pokemonFuture = _pokemonService.getAllLimited();

      // Also fetch the full list in the background for the game.
      _pokemonService.getAllLimited(limit: 898).then((fullList) {
        _allPokemonsForGame = fullList;
      });
    });
  }

  void _filterByType(String type) {
    setState(() {
      _pokemonFuture = _pokemonService.getByType(type);
    });
  }

  void _filterByGeneration(int generation) {
    setState(() {
      _pokemonFuture = _pokemonService.getByGeneration(generation);
    });
  }

  void _clearFilters() {
    _fetchAndSetInitialPokemon();
    Navigator.of(context).pop();
  }

  void _showSearchModal() {
    Navigator.pop(context); // Close the main filter menu
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          top: 20,
          left: 20,
          right: 20,
        ),
        child: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Tapez pour rechercher (ex: Pikachu ou 025)',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            _searchQuery = value;
            _applyFilters();
          },
        ),
      ),
    );
  }

  void _showFilterMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext bc) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Color(0xFF252525),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.0),
              topRight: Radius.circular(24.0),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.gamepad, color: Colors.white),
                title: const Text(
                  'Jeu : Quel est ce Pokémon ?',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  if (_allPokemonsForGame.isNotEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            PokemonGuessPage(allPokemons: _allPokemonsForGame),
                      ),
                    );
                  }
                },
              ),
              const Divider(color: Colors.white54),
              ListTile(
                leading: const Icon(Icons.apps, color: Colors.white),
                title: const Text(
                  'Filtrer par type',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () async {
                  Navigator.pop(context);
                  final selectedType = await showDialog<String>(
                    context: context,
                    builder: (_) => PokemonTypesDialog(),
                  );
                  if (selectedType != null) {
                    _filterByType(selectedType);
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.tag, color: Colors.white),
                title: const Text(
                  'Filtrer par génération',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () async {
                  Navigator.pop(context);
                  final selectedGen = await showDialog<int>(
                    context: context,
                    builder: (_) => const PokemonGenerationDialog(),
                  );
                  if (selectedGen != null) {
                    _filterByGeneration(selectedGen);
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.search, color: Colors.white),
                title: const Text(
                  'Rechercher',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: _showSearchModal,
              ),
              const Divider(color: Colors.white54),
              ListTile(
                leading: const Icon(Icons.clear, color: Colors.white),
                title: const Text(
                  'Vider les filtres',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: _clearFilters,
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFilterMenu(context),
        backgroundColor: const Color(0xFF252525),
        child: const Icon(Icons.filter_list, color: Colors.white),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child: Row(
                  children: [
                    Image.network(
                      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/53/Poké_Ball_icon.svg/1024px-Poké_Ball_icon.svg.png?20161023215848',
                      height: 40,
                    ),
                    const SizedBox(width: 16),
                    const Text(
                      'My Pokedex',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: FutureBuilder<List<Pokemon>>(
                  future: _pokemonFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text("Erreur: ${snapshot.error}"));
                    }
                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Center(
                        child: Text("Aucun Pokémon ne correspond à votre recherche."),
                      );
                    }

                    final pokemons = snapshot.data!;

                    return GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 1.4,
                          ),
                      itemCount: pokemons.length,
                      itemBuilder: (context, index) {
                        return PokemonCard(pokemon: pokemons[index]);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
