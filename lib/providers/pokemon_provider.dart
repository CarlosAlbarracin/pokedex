import 'package:flutter/material.dart';
import '../models/pokemon.dart';
import '../services/pokemon_service.dart';

class PokemonProvider extends ChangeNotifier {
  final PokemonService _service = PokemonService();

  List<Pokemon> _allPokemons = [];
  List<Pokemon> pokemons = [];

  bool isLoading = true;
  String searchQuery = '';

  List<Pokemon> get allPokemons => _allPokemons;

  Future<void> loadPokemons() async {
    isLoading = true;
    notifyListeners();

    _allPokemons = await _service.fetchPokemons();
    _applyFilters();

    isLoading = false;
    notifyListeners();
  }

  void updateSearch(String value) {
    searchQuery = value.toLowerCase();
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    pokemons = _allPokemons.where((pokemon) {
      return pokemon.name.toLowerCase().contains(searchQuery);
    }).toList();
  }
}
