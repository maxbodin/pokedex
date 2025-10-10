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
  final PokemonService _pokemonService = PokemonService();

  // The master list of Pokémon from the last network fetch (type, gen, or all).
  List<Pokemon>? _masterPokemonList;

  // The list of Pokémon currently displayed on the screen (after search filtering).
  List<Pokemon> _filteredPokemonList = [];

  bool _isLoading = true;
  String? _errorMessage;

  List<Pokemon> _allPokemonsForGame = [];

  @override
  void initState() {
    super.initState();
    _loadPokemons();
  }

  /// A generic function to load Pokémon from the API.
  /// It can be used for the initial load, or for filtering by type/generation.
  Future<void> _loadPokemons({Future<List<Pokemon>>? loader}) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    // If it's the very first load, also fetch the full list for the game.
    if (loader == null) {
      _pokemonService.getAllLimited(limit: 898).then((fullList) {
        _allPokemonsForGame = fullList;
      });
    }

    try {
      // Use the provided loader, or the default one if null.
      final pokemons = await (loader ?? _pokemonService.getAllLimited());
      setState(() {
        _masterPokemonList = pokemons;
        _filteredPokemonList =
            pokemons; // Initially, the filtered list is the full list.
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = "Erreur: $e";
        _isLoading = false;
      });
    }
  }

  /// Filters the master list locally based on a search query.
  void _performSearch(String query) {
    if (_masterPokemonList == null) return;

    final queryLower = query.toLowerCase().trim();

    if (queryLower.isEmpty) {
      // If the search bar is empty, show the full master list.
      setState(() {
        _filteredPokemonList = List.from(_masterPokemonList!);
      });
      return;
    }

    // Filter the list by name or Pokedex ID.
    final filtered = _masterPokemonList!.where((pokemon) {
      final nameMatches = pokemon.name.toLowerCase().contains(queryLower);
      final idMatches = pokemon.pokedexId.toString().contains(queryLower);
      return nameMatches || idMatches;
    }).toList();

    setState(() {
      _filteredPokemonList = filtered;
    });
  }

  void _filterByType(String type) {
    _loadPokemons(loader: _pokemonService.getByType(type));
  }

  void _filterByGeneration(int generation) {
    _loadPokemons(loader: _pokemonService.getByGeneration(generation));
  }

  void _clearFilters() {
    _loadPokemons();
    Navigator.of(context).pop();
  }

  // --- UI Methods for Modals ---

  void _showSearchModal() {
    Navigator.pop(context); // Close the main filter menu.
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          top: 20,
          left: 20,
          right: 20,
        ),
        child: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Tapez pour rechercher (ex: Pikachu ou 25)',
            border: OutlineInputBorder(),
            suffixIcon: Icon(Icons.search),
          ),
          onChanged: _performSearch,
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
                child: _buildPokemonDisplay(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the main content area based on the current state (loading, error, data).
  Widget _buildPokemonDisplay() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(child: Text(_errorMessage!));
    }

    if (_filteredPokemonList.isEmpty) {
      return const Center(
        child: Text("Aucun Pokémon ne correspond à votre recherche."),
      );
    }

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.4,
      ),
      itemCount: _filteredPokemonList.length,
      itemBuilder: (context, index) {
        return PokemonCard(pokemon: _filteredPokemonList[index]);
      },
    );
  }
}
