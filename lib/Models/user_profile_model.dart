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
}
