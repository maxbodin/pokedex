import 'package:flutter/material.dart';

import '../../data/models/pokemon.model.dart';
import '../modals/pokemon_generation.dialog.dart';
import '../modals/pokemon_types.dialog.dart';
import '../widgets/pokemon_card.widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Pokemon> _allPokemons = Pokemon.mockList();
  List<Pokemon> _filteredPokemons = [];

  String? _selectedType;
  int? _selectedGeneration;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _filteredPokemons = _allPokemons;
  }

  void _applyFilters() {
    List<Pokemon> filtered = _allPokemons;

    // Type filter
    if (_selectedType != null) {
      filtered = filtered
          .where((p) => p.types.any((t) => t.name == _selectedType))
          .toList();
    }

    // Generation filter
    if (_selectedGeneration != null) {
      filtered = filtered
          .where((p) => p.generation == _selectedGeneration)
          .toList();
    }

    // Search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (p) => p.name.toLowerCase().contains(_searchQuery.toLowerCase()),
          )
          .toList();
    }

    setState(() {
      _filteredPokemons = filtered;
    });
  }

  void _clearFilters() {
    setState(() {
      _selectedType = null;
      _selectedGeneration = null;
      _searchQuery = '';
      _filteredPokemons = _allPokemons;
    });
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
                leading: const Icon(Icons.apps, color: Colors.white),
                title: const Text(
                  'Tous les types',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () async {
                  Navigator.pop(context); // Close bottom sheet
                  final selectedType = await showDialog<String>(
                    context: context,
                    builder: (_) => PokemonTypesDialog(),
                  );
                  if (selectedType != null) {
                    setState(() {
                      _selectedType = selectedType;
                    });
                    _applyFilters();
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.tag, color: Colors.white),
                title: const Text(
                  'Toutes les générations',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () async {
                  Navigator.pop(context);
                  final selectedGen = await showDialog<int>(
                    context: context,
                    builder: (_) => const PokemonGenerationDialog(),
                  );
                  if (selectedGen != null) {
                    setState(() {
                      _selectedGeneration = selectedGen;
                    });
                    _applyFilters();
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
                child: _filteredPokemons.isEmpty
                    ? const Center(
                        child: Text(
                          "Aucun Pokémon ne correspond à votre recherche.",
                        ),
                      )
                    : GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 1.4,
                            ),
                        itemCount: _filteredPokemons.length,
                        itemBuilder: (context, index) {
                          return PokemonCard(pokemon: _filteredPokemons[index]);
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
