import 'package:flutter/material.dart';

import '../../data/models/pokemon_type.model.dart';

class PokemonTypeBubble extends StatelessWidget {
  final PokemonType type;

  const PokemonTypeBubble({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: type.color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        type.name,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
