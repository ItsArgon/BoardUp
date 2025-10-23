import 'package:flutter/material.dart';
import 'dart:io';

//Presenter for Profile Page
class ProfilePagePresenter {
  final void Function() onProfileUpdated;

  //Internal state
  String _name = "John Doe";
  String _email = "johndoe@example.com";
  String _description = "This is a short description about the user.";
  List<String> _favoriteGames = ["Catan", "Monopoly", "Chess"];
  List<String> _favoriteGameGenres = ["Strategy", "Family", "Cooperative"];
  File? _profileImage;

  ProfilePagePresenter({required this.onProfileUpdated});

  //Getters
  String get name => _name;
  String get email => _email;
  String get description => _description;
  List<String> get favoriteGames => List.unmodifiable(_favoriteGames);
  List<String> get favoriteGameGenres => List.unmodifiable(_favoriteGameGenres);
  File? get profileImage => _profileImage;

  //Update methods
  void updateProfile({String? description, List<String>? favoriteGames, 
  List<String>? favoriteGameGenres, File? profileImage}) {

    if (description != null) _description = description;
    if (favoriteGames != null) _favoriteGames = favoriteGames;
    if (favoriteGameGenres != null) _favoriteGameGenres = favoriteGameGenres;
    if (profileImage != null) _profileImage = profileImage;
    onProfileUpdated();
  }

  //Navigate to edit page
  Future<void> openEditProfile(BuildContext context) async {
    final result = await Navigator.pushNamed(
      context,
      '/edit_profile', // must match main.dart
      arguments: {'description': _description, 'games': _favoriteGames, 
      'genres': _favoriteGameGenres, 'profileImage': _profileImage},
    );

    if (result != null && result is Map) {
      updateProfile(
        description: result['description'],
        favoriteGames: List<String>.from(result['games']),
        favoriteGameGenres: List<String>.from(result['genres']),
        profileImage: result['profileImage'],
      );
    }
  }
}
