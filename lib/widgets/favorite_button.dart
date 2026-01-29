import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/profile_provider.dart';

class FavoriteButton extends StatelessWidget {
  final String pokemonName;

  const FavoriteButton({
    super.key,
    required this.pokemonName,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (_, provider, __) {
        final isFavorite =
            provider.profile.favoritePokemons.contains(pokemonName);

        return IconButton(
          icon: Icon(
            isFavorite ? Icons.star : Icons.star_border,
            color: isFavorite ? Colors.amber : Colors.grey,
          ),
          onPressed: () {
            if (isFavorite) {
              provider.removeFavoritePokemon(pokemonName);
            } else {
              provider.addFavoritePokemon(pokemonName);
            }
          },
        );
      },
    );
  }
}
