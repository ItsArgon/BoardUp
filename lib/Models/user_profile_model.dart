class UserProfileModel {
  String username;
  String description;
  String profileImagePath;
  List<String> favoriteGames;
  List<String> favoriteGameGenres;

  UserProfileModel({
    required this.username,
    required this.description,
    required this.profileImagePath,
    required this.favoriteGames,
    required this.favoriteGameGenres,
  });

  Map<String, dynamic> toMap() {
    return {
      'username': username,
      'description': description,
      'profileImagePath': profileImagePath,
      'favoriteGames': favoriteGames,
      'favoriteGameGenres': favoriteGameGenres,
    };
  }

  factory UserProfileModel.fromMap(Map<String, dynamic> map) {
    return UserProfileModel(
      username: map['username'] ?? '',
      description: map['description'] ?? '',
      profileImagePath: map['profileImagePath'] ?? '',
      favoriteGames:
          List<String>.from(map['favoriteGames'] ?? const <String>[]),
      favoriteGameGenres:
          List<String>.from(map['favoriteGameGenres'] ?? const <String>[]),
    );
  }
}
