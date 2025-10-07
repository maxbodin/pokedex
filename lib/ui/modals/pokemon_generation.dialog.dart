import 'package:flutter/material.dart';

class PokemonGenerationDialog extends StatelessWidget {
  const PokemonGenerationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 2.5,
          ),
          itemCount: 8, // 8 Generations
          itemBuilder: (context, index) {
            final generation = index + 1;
            return InkWell(
              onTap: () {
                Navigator.of(context).pop(generation);
              },
              child: Card(
                child: Center(
                  child: Text(
                    'Génération $generation',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
