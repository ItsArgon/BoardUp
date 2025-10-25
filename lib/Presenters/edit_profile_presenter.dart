import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../Models/user_profile_model.dart';
import '../Models/firebase_repository.dart';

class EditProfilePresenter {
  final UserProfileModel _userProfile;
  final VoidCallback onUpdate;
  final FirebaseRepository _repository = FirebaseRepository();

  EditProfilePresenter({
    required UserProfileModel userProfile,
    required this.onUpdate,
  }) : _userProfile = userProfile;

  //Getters
  String get username => _userProfile.username;
  String get description => _userProfile.description;
  String get profileImagePath => _userProfile.profileImagePath;
  List<String> get favoriteGames => _userProfile.favoriteGames;
  List<String> get favoriteGenres => _userProfile.favoriteGameGenres;

  //Update Methods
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
    if (trimmed.isNotEmpty &&
        !_userProfile.favoriteGameGenres.contains(trimmed)) {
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

  //Save changes locally and to Firebase
  Future<void> saveChanges(BuildContext context) async {
    try {
      //If profile image is local, upload to Firebase Storage
      if (_userProfile.profileImagePath.isNotEmpty &&
          !_userProfile.profileImagePath.startsWith('https://')) {
        final url = await _repository.uploadProfileImage(
          File(_userProfile.profileImagePath),
        );
        _userProfile.profileImagePath = url;
      }

      //Save profile to Firestore
      await _repository.setUserProfile(_userProfile);

      //Go back
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to save changes: $e")),
      );
    }
  }
}
