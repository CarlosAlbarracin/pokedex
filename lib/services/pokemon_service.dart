import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class PokemonService {
  Future<List<Pokemon>> fetchPokemons() async {
    final response = await http.get(
      Uri.parse('https://pokeapi.co/api/v2/pokemon?limit=30'),
    );

    if (response.statusCode != 200) {
      throw Exception('Error al cargar pokemons');
    }

    final data = json.decode(response.body);
    final List results = data['results'];

    List<Pokemon> pokemons = [];

    for (var item in results) {
      final pokemonResponse = await http.get(Uri.parse(item['url']));
      final pokemonData = json.decode(pokemonResponse.body);
      pokemons.add(Pokemon.fromJson(pokemonData));
    }

    return pokemons;
  }
}
