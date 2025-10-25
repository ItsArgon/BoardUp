import 'dart:io';
import 'package:flutter/material.dart';
import '../Models/firebase_repository.dart';
import '../Models/user_profile_model.dart';

class ProfilePagePresenter {
  final void Function() onProfileUpdated;
  final FirebaseRepository _repository = FirebaseRepository();

  //Always initialized to a valid placeholder
  UserProfileModel _profile = UserProfileModel(
    username: "Loading...",
    description: "Fetching profile data...",
    profileImagePath: "",
    favoriteGames: [],
    favoriteGameGenres: [],
  );

  bool _usingTestProfile = false;

  ProfilePagePresenter({required this.onProfileUpdated});

  //Getters
  String get name => _profile.username;
  String get email =>
      _usingTestProfile ? "guest@example.com" : _repository.userId;
  String get description => _profile.description;
  List<String> get favoriteGames => _profile.favoriteGames;
  List<String> get favoriteGameGenres => _profile.favoriteGameGenres;
  String? get profileImagePath => _profile.profileImagePath;
  bool get hasProfile => _profile.username != "Loading...";

  //Load profile (with safe fallback)
  Future<void> loadUserProfile() async {
    try {
      UserProfileModel? loadedProfile;

      //Try Firebase first
      try {
        loadedProfile = await _repository.getUserProfile();
      } catch (e) {
        debugPrint("Firebase not available: $e");
      }

      if (loadedProfile == null) {
        _usingTestProfile = true;
        _profile = UserProfileModel(
          username: "Guest User",
          description:
              "This is a local test profile. Log in to load your actual data.",
          profileImagePath: "",
          favoriteGames: ["Catan", "Chess", "Monopoly"],
          favoriteGameGenres: ["Strategy", "Casual"],
        );
      } else {
        _profile = loadedProfile;
      }

      onProfileUpdated();
    } catch (e) {
      debugPrint("Error loading profile: $e");
      _profile = UserProfileModel(
        username: "Guest User",
        description: "Profile unavailable.",
        profileImagePath: "",
        favoriteGames: [],
        favoriteGameGenres: [],
      );
      _usingTestProfile = true;
      onProfileUpdated();
    }
  }

  //Update profile
  Future<void> updateProfile({
    String? description,
    List<String>? favoriteGames,
    List<String>? favoriteGameGenres,
    File? profileImage,
  }) async {
    if (description != null) _profile.description = description;
    if (favoriteGames != null) _profile.favoriteGames = favoriteGames;
    if (favoriteGameGenres != null) {
      _profile.favoriteGameGenres = favoriteGameGenres;
    }

    if (profileImage != null) {
      try {
        final downloadUrl = await _repository.uploadProfileImage(profileImage);
        _profile.profileImagePath = downloadUrl;
      } catch (e) {
        debugPrint("Skipping image upload: $e");
        _profile.profileImagePath = profileImage.path;
      }
    }

    //Save only if logged in
    if (!_usingTestProfile) {
      try {
        await _repository.setUserProfile(_profile);
      } catch (e) {
        debugPrint("Failed to save profile: $e");
      }
    }

    onProfileUpdated();
  }

  //Navigate to edit profile
  Future<void> openEditProfile(BuildContext context) async {
    final result = await Navigator.pushNamed(
      context,
      '/edit_profile',
      arguments: {
        'description': _profile.description,
        'games': _profile.favoriteGames,
        'genres': _profile.favoriteGameGenres,
        'profileImagePath': _profile.profileImagePath,
      },
    );

    if (result != null && result is Map) {
      final newDescription = result['description'] as String?;
      final newGames = List<String>.from(result['games'] ?? []);
      final newGenres = List<String>.from(result['genres'] ?? []);
      final newImagePath = result['profileImagePath'] as String?;

      File? imageFile;
      if (newImagePath != null && File(newImagePath).existsSync()) {
        imageFile = File(newImagePath);
      }

      await updateProfile(
        description: newDescription,
        favoriteGames: newGames,
        favoriteGameGenres: newGenres,
        profileImage: imageFile,
      );
    }
  }
}
