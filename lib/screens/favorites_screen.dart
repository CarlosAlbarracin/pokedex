import 'package:flutter/material.dart';
import 'package:pokedex/screens/home_screen.dart';
import 'package:provider/provider.dart';
import '../providers/pokemon_provider.dart';
import '../providers/profile_provider.dart';


class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final pokemonProvider = context.read<PokemonProvider>();
      if (pokemonProvider.allPokemons.isEmpty) {
        pokemonProvider.loadPokemons();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfileProvider>();
    final pokemonProvider = context.watch<PokemonProvider>();

    if (profileProvider.isLoading || pokemonProvider.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final favorites = pokemonProvider.allPokemons.where(
      (pokemon) =>
          profileProvider.profile.favoritePokemons.contains(pokemon.name),
    ).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos ❤️')),
      body: favorites.isEmpty
          ? const Center(child: Text('No tienes favoritos aún'))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (_, index) {
                return PokemonCard(pokemon: favorites[index]);
              },
            ),
    );
  }
}
