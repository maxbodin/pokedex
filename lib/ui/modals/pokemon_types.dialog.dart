import 'package:flutter/material.dart';

import '../../data/models/pokemon_type.model.dart';

class PokemonTypesDialog extends StatelessWidget {
  final List<PokemonType> types = PokemonType.allTypes;

  PokemonTypesDialog({super.key});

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
          itemCount: types.length,
          itemBuilder: (context, index) {
            final type = types[index];
            return InkWell(
              onTap: () {
                Navigator.of(context).pop(type.name);
              },
              child: Card(
                color: type.color,
                child: Center(
                  child: Text(
                    type.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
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
