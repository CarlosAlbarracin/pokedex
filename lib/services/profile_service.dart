import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';

class ProfileService {
  static const _profileKey = 'userProfile';

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_profileKey, jsonEncode(profile.toJson()));
  }

  Future<UserProfile> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_profileKey);

    if (data == null) {
      return UserProfile(
        nickname: 'iptdevs',
        email: '',
        genres: [],
        favoritePokemons: [],
      );
    }
     final json = jsonDecode(data);
    return UserProfile(
      nickname: json['nickname'],
      email: json['email'],
      genres: List<String>.from(json['genres'] ?? []),
      favoritePokemons: List<String>.from(json['favoritePokemons'] ?? []),
    );

   
  }
}
