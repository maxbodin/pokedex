// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Pokemon _$PokemonFromJson(Map<String, dynamic> json) => Pokemon(
  id: (json['id'] as num).toInt(),
  pokedexId: (json['pokedexId'] as num).toInt(),
  name: json['name'] as String,
  image: json['image'] as String,
  sprite: json['sprite'] as String,
  stats: PokemonStats.fromJson(json['stats'] as Map<String, dynamic>),
  apiTypes: (json['apiTypes'] as List<dynamic>)
      .map((e) => PokemonType.fromJson(e as Map<String, dynamic>))
      .toList(),
  apiGeneration: (json['apiGeneration'] as num).toInt(),
  apiResistances: (json['apiResistances'] as List<dynamic>)
      .map((e) => PokemonResistance.fromJson(e as Map<String, dynamic>))
      .toList(),
  apiEvolutions: (json['apiEvolutions'] as List<dynamic>)
      .map((e) => PokemonRef.fromJson(e as Map<String, dynamic>))
      .toList(),
  apiPreEvolution: json['apiPreEvolution'] == null
      ? null
      : PokemonRef.fromJson(json['apiPreEvolution'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PokemonToJson(Pokemon instance) => <String, dynamic>{
  'id': instance.id,
  'pokedexId': instance.pokedexId,
  'name': instance.name,
  'image': instance.image,
  'sprite': instance.sprite,
  'apiGeneration': instance.apiGeneration,
  'stats': instance.stats,
  'apiTypes': instance.apiTypes,
  'apiResistances': instance.apiResistances,
  'apiEvolutions': instance.apiEvolutions,
  'apiPreEvolution': instance.apiPreEvolution,
};
