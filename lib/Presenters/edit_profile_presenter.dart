import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../Models/user_profile_model.dart';
import '../profile_page_repository.dart';

class EditProfilePresenter {
  final UserProfileModel _userProfile;
  final VoidCallback onUpdate;
  final FirebaseProfilePageRepository _repository;

  EditProfilePresenter({
    required UserProfileModel userProfile,
    required this.onUpdate,
    required FirebaseProfilePageRepository repository,
  })  : _userProfile = userProfile,
        _repository = repository;

  //List of board game genres for toggling
  static const List<String> availableGenres = [
    "Abstract",
    "Adventure",
    "Area Control",
    "Card Game",
    "Cooperative",
    "Deck-Building",
    "Dice Game",
    "Economic",
    "Engine-Building",
    "Family",
    "Legacy",
    "Party",
    "Puzzle",
    "Social Deduction",
    "Strategy",
    "Thematic",
    "Tile Placement",
    "Trivia",
    "War",
    "Worker Placement",
  ];

  //Getters
  String get username => _userProfile.username;
  String get description => _userProfile.description;
  String get profileImagePath => _userProfile.profileImagePath;
  List<String> get favoriteGames => _userProfile.favoriteGames;
  List<String> get favoriteGenres => _userProfile.favoriteGameGenres;

  //Genre selection logic
  bool isGenreSelected(String genre) =>
      _userProfile.favoriteGameGenres.contains(genre);

  void toggleGenre(String genre) {
    if (isGenreSelected(genre)) {
      _userProfile.favoriteGameGenres.remove(genre);
    } else {
      _userProfile.favoriteGameGenres.add(genre);
    }
    onUpdate();
  }

  //Profile field updates
  void updateUsername(String newUsername) {
    _userProfile.username = newUsername.trim();
    onUpdate();
  }

  void updateDescription(String newDescription) {
    _userProfile.description = newDescription.trim();
    onUpdate();
  }

  //Favorite games
  void addGame(String game) {
    final trimmed = game.trim();
    if (trimmed.isNotEmpty && !_userProfile.favoriteGames.contains(trimmed)) {
      _userProfile.favoriteGames.add(trimmed);
      onUpdate();
    }
  }

  void removeGame(String game) {
    _userProfile.favoriteGames.remove(game);
    onUpdate();
  }

  //Image picker
  Future<void> pickProfileImage(BuildContext context) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      _userProfile.profileImagePath = picked.path;
      onUpdate();
    }
  }

  //Save changes to Firebase
  Future<void> saveChanges(BuildContext context) async {
    try {
      //Upload image if it's a local file path
      if (_userProfile.profileImagePath.isNotEmpty &&
          !_userProfile.profileImagePath.startsWith('https://')) {
        final url = await _repository.uploadProfileImage(
          File(_userProfile.profileImagePath),
        );
        _userProfile.profileImagePath = url;
      }

      //Save profile to Firestore
      await _repository.setUserProfile(_userProfile);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile saved successfully.")),
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to save profile: $e")),
      );
    }
  }
}
