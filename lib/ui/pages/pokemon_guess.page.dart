import 'dart:async';
import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../data/models/pokemon.model.dart';

class PokemonGuessPage extends StatefulWidget {
  final List<Pokemon> allPokemons;
  const PokemonGuessPage({super.key, required this.allPokemons});

  @override
  State<PokemonGuessPage> createState() => _PokemonGuessPageState();
}

class _PokemonGuessPageState extends State<PokemonGuessPage> {
  late Pokemon _correctPokemon;
  late List<String> _nameOptions;
  int _score = 0;
  int _lives = 3;

  String? _selectedName;
  bool _isAnswered = false;

  @override
  void initState() {
    super.initState();
    _setupNewRound();
  }

  void _setupNewRound() {
    if (widget.allPokemons.isEmpty) return;

    setState(() {
      _isAnswered = false;
      _selectedName = null;

      _correctPokemon =
      widget.allPokemons[Random().nextInt(widget.allPokemons.length)];

      // Get 3 other unique random names.
      List<Pokemon> tempList = List.from(widget.allPokemons);
      tempList.removeWhere((p) => p.name == _correctPokemon.name);
      tempList.shuffle();

      _nameOptions = [
        _correctPokemon.name,
        tempList[0].name,
        tempList[1].name,
        tempList[2].name,
      ];
      _nameOptions.shuffle();
    });
  }

  void _checkAnswer(String selectedName) {
    if (_isAnswered) return; // Prevent multiple answers.

    setState(() {
      _isAnswered = true;
      _selectedName = selectedName;

      if (selectedName == _correctPokemon.name) {
        _score++;
      } else {
        _lives--;
      }
    });

    // Wait for 2 seconds to show the result, then proceed.
    Timer(const Duration(seconds: 2), () {
      if (_lives == 0) {
        _showGameOverDialog();
      } else {
        _setupNewRound();
      }
    });
  }

  Color _getButtonColor(String name) {
    if (!_isAnswered) {
      // Default color before an answer is given.
      return Theme.of(context).colorScheme.secondaryContainer;
    }
    if (name == _correctPokemon.name) {
      // Correct answer is always green after answering.
      return Colors.green.shade300;
    }
    if (name == _selectedName) {
      // The selected wrong answer is red.
      return Colors.red.shade300;
    }
    // Other incorrect options remain default.
    return Theme.of(context).colorScheme.secondaryContainer;
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Partie terminée !'),
        content: Text('Votre score final est de $_score.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _score = 0;
                _lives = 3;
              });
              _setupNewRound();
            },
            child: const Text('Rejouer'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close dialog.
              Navigator.of(context).pop(); // Go back to home page.
            },
            child: const Text('Quitter'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Qui est ce Pokémon ?",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            children: [
              // --- Score and Lives Display ---
              _buildScoreboard(),
              const Spacer(),

              // --- Pokémon Image Display ---
              _buildPokemonImage(),
              const Spacer(),

              // --- Answer Options Grid ---
              _buildAnswerGrid(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreboard() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Score.
        Column(
          children: [
            Text(
              'SCORE',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              _score.toString(),
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        // Lives.
        Row(
          children: List.generate(3, (index) {
            return Icon(
              index < _lives ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
              size: 30,
            );
          }),
        ),
      ],
    );
  }

  Widget _buildPokemonImage() {
    // Safety check in case the pokemon list is empty.
    if (!mounted || widget.allPokemons.isEmpty) {
      return const SizedBox(height: 250);
    }

    // Define the image widget once to avoid repetition.
    final pokemonImage = CachedNetworkImage(
      imageUrl: _correctPokemon.image,
      fit: BoxFit.contain,
      placeholder: (context, url) =>
      const Center(child: CircularProgressIndicator()),
      errorWidget: (context, url, error) => const Icon(Icons.error),
    );

    return Container(
      height: 250,
      width: 250,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        shape: BoxShape.circle,
      ),
      // Conditionally apply the ColorFiltered widget.
      // If not answered, wrap the image in a filter to create the silhouette.
      // If answered, show the original image directly without any filter.
      child: !_isAnswered
          ? ColorFiltered(
        colorFilter: const ColorFilter.mode(
          Colors.black,
          BlendMode.srcIn,
        ),
        child: pokemonImage,
      )
          : pokemonImage,
    );
  }

  Widget _buildAnswerGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 2.5,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        final name = _nameOptions[index];
        return FilledButton(
          onPressed: () => _checkAnswer(name),
          style: FilledButton.styleFrom(
            backgroundColor: _getButtonColor(name),
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        );
      },
    );
  }
}