import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/pokemon.model.dart';

class PokemonService {
  final String _baseUrl = "https://pokebuildapi.fr/api/v1";

  /// Fetch a limited number of Pokémon for a faster initial load.
  Future<List<Pokemon>> getAllLimited({int limit = 151}) async {
    return _fetchPokemonList('$_baseUrl/pokemon/limit/$limit');
  }

  /// Fetch Pokémon by a specific generation.
  Future<List<Pokemon>> getByGeneration(int generation) async {
    return _fetchPokemonList('$_baseUrl/pokemon/generation/$generation');
  }

  /// Fetch Pokémon by a specific type.
  Future<List<Pokemon>> getByType(String type) async {
    return _fetchPokemonList('$_baseUrl/pokemon/type/$type');
  }

  /// Fetch a single Pokémon by its Pokedex ID.
  Future<Pokemon> getPokemonById(int id) async {
    final url = '$_baseUrl/pokemon/$id';
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Pokemon.fromJson(jsonData);
      } else {
        throw Exception('Failed to load Pokémon with ID $id. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching Pokémon with ID $id: $e');
    }
  }

  /// Private helper method to avoid code duplication.
  Future<List<Pokemon>> _fetchPokemonList(String url) async {
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Pokemon.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load Pokémon list from $url');
      }
    } catch (e) {
      throw Exception('Error fetching Pokémon: $e');
    }
  }
}
