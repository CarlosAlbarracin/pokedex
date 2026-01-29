import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/pokemon_provider.dart';
import '../providers/profile_provider.dart';
import '../providers/auth_provider.dart';

import '../models/pokemon.dart';
import 'profile_screen.dart';
import 'favorites_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final pokemonProvider = context.watch<PokemonProvider>();
    final profileProvider = context.watch<ProfileProvider>();
    final authProvider = context.read<AuthProvider>();

    if (pokemonProvider.isLoading ||
        profileProvider.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final List<Pokemon> pokemons = pokemonProvider.pokemons;

    /// 🔹 Tipos preferidos del usuario
    final preferredTypes =
        profileProvider.profile.genres;

    /// 🔹 Filtrado por tipo + buscador
    final filteredPokemons = pokemons.where((pokemon) {
      final matchesSearch =
          pokemon.name.toLowerCase().contains(
                searchQuery.toLowerCase(),
              );

      final matchesType = preferredTypes.isEmpty ||
          pokemon.types.any(preferredTypes.contains);

      return matchesSearch && matchesType;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokédex'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FavoritesScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProfileScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authProvider.logout();
              if (!mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
                (_) => false,
              );
            },
          ),
        ],
      ),

      ///  Buscador
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Buscar Pokémon...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          ///  Lista
          Expanded(
            child: filteredPokemons.isEmpty
                ? const Center(
                    child: Text(
                      'No hay Pokémon para mostrar',
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredPokemons.length,
                    itemBuilder: (_, index) {
                      final pokemon = filteredPokemons[index];
                      return PokemonCard(pokemon: pokemon);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

/// 🧱 CARD DE POKÉMON
class PokemonCard extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonCard({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfileProvider>();
    final favorites =
        profileProvider.profile.favoritePokemons;

    final isFavorite =
        favorites.contains(pokemon.name);

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      child: ListTile(
        leading: Image.network(
          pokemon.image,
          width: 60,
          height: 60,
          fit: BoxFit.contain,
        ),
        title: Text(
          pokemon.name.toUpperCase(),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          pokemon.types.map((e) => e.toUpperCase()).join(', '),
        ),
        trailing: IconButton(
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : null,
          ),
          onPressed: () {
            if (isFavorite) {
              profileProvider
                  .profile
                  .favoritePokemons
                  .remove(pokemon.name);
            } else {
              profileProvider
                  .profile
                  .favoritePokemons
                  .add(pokemon.name);
            }
            profileProvider.notifyListeners();
          },
        ),
      ),
    );
  }
}
