import 'package:image_picker/image_picker.dart';
import 'package:commit_crew_project/Models/user_profile_model.dart';
import 'package:flutter/material.dart';

class EditProfilePresenter {
  final UserProfileModel _userProfile;
  final VoidCallback onUpdate; // callback to refresh the view

  EditProfilePresenter({
    required UserProfileModel userProfile,
    required this.onUpdate,
  }) : _userProfile = userProfile;

  // --- Getters ---
  String get username => _userProfile.username;
  String get description => _userProfile.description;
  String get profileImagePath => _userProfile.profileImagePath;
  List<String> get favoriteGames => _userProfile.favoriteGames;
  List<String> get favoriteGenres => _userProfile.favoriteGameGenres;

  // --- Update Methods ---
  void updateUsername(String newUsername) {
    _userProfile.username = newUsername.trim();
    onUpdate();
  }

  void updateDescription(String newDescription) {
    _userProfile.description = newDescription.trim();
    onUpdate();
  }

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

  void addGenre(String genre) {
    final trimmed = genre.trim();
    if (trimmed.isNotEmpty && !_userProfile.favoriteGameGenres.contains(trimmed)) {
      _userProfile.favoriteGameGenres.add(trimmed);
      onUpdate();
    }
  }

  void removeGenre(String genre) {
    _userProfile.favoriteGameGenres.remove(genre);
    onUpdate();
  }

  Future<void> pickProfileImage(BuildContext context) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      _userProfile.profileImagePath = picked.path;
      onUpdate();
    }
  }

  //Save changes and return result to previous page
  void saveChanges(BuildContext context) {
    Navigator.pop(context, {
      'username': _userProfile.username,
      'description': _userProfile.description,
      'games': _userProfile.favoriteGames,
      'genres': _userProfile.favoriteGameGenres,
      'profileImage': _userProfile.profileImagePath,
    });
  }
}