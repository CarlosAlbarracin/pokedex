import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../services/profile_service.dart';

class ProfileProvider extends ChangeNotifier {
  final ProfileService _service = ProfileService();

  /// PERFIL SIEMPRE INICIALIZADO 
  UserProfile profile = UserProfile(
    nickname: '',
    email: '',
    genres: [],
    favoritePokemons: [],
  );
  
  

  bool isLoading = true;

  /// Carga del perfil 
  Future<void> loadProfile() async {
    profile = await _service.loadProfile();
    isLoading = false;
    notifyListeners();
  }

  /// Actualiza nombre
  void updateNickname(String value) {
    profile.nickname = value;
    notifyListeners();
  }

  /// Actualiza email
  void updateEmail(String value) {
    profile.email = value;
    notifyListeners();
  }

  /// Agrega o quita tipos de Pokémon favoritos
  void toggleGenre(String genre) {
    if (profile.genres.contains(genre)) {
      profile.genres.remove(genre);
    } else {
      profile.genres.add(genre);
    }
    notifyListeners();
  }

  /// Añade un Pokémon favorito
  void addFavoritePokemon(String name) {
    if (!profile.favoritePokemons.contains(name)) {
      profile.favoritePokemons.add(name);
      saveProfile();
      notifyListeners();
    }
  }

  /// Elimina un Pokémon favorito
  void removeFavoritePokemon(String name) {
    profile.favoritePokemons.remove(name);
    saveProfile();
    notifyListeners();
  }

  bool isFavorite(String name) {
    return profile.favoritePokemons.contains(name);
  }
  

  /// Guarda el perfil
  Future<void> saveProfile() async {
    await _service.saveProfile(profile);
  }
}
