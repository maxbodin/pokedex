import 'package:flutter/material.dart';
import 'package:pokedex_app/data/models/pokemon_resistance.model.dart';

class PokemonResistanceBubble extends StatelessWidget {
  final PokemonResistance resistance;

  const PokemonResistanceBubble({super.key, required this.resistance});

  /// Helper to determine the color based on the damage relation.
  Color _getBackgroundColor() {
    switch (resistance.damageRelation) {
      case 'vulnerable':
      case 'twice_vulnerable':
        return Colors.red.shade100;
      case 'resistant':
      case 'twice_resistant':
        return Colors.green.shade100;
      case 'immune':
        return Colors.blue.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  /// Helper to get the display text for the multiplier.
  String _getMultiplierText() {
    switch (resistance.damageRelation) {
      case 'immune':
        return 'x0';
      case 'twice_resistant':
        return 'x0.25';
      case 'resistant':
        return 'x0.5';
      case 'twice_vulnerable':
        return 'x4';
      case 'vulnerable':
        return 'x2';
      default:
        return 'x1';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            resistance.name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            _getMultiplierText(),
            style: TextStyle(
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}