class UserProfile {
  String nickname;
  String email;
  List<String> genres;
  List<String> favoritePokemons;

  UserProfile({
    required this.nickname,
    required this.email,
    required this.genres,
    required this.favoritePokemons,
  });

  Map<String, dynamic> toJson() => {
        'nickname': nickname,
        'email': email,
        'genres': genres,
        'favoritePokemons': favoritePokemons,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      nickname: json['nickname'] ?? '',
      email: json['email'] ?? '',
      genres: List<String>.from(json['genres'] ?? []),
      favoritePokemons: List<String>.from(json['favoritePokemons'] ?? []),
    );
  }
}
