import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'user_profile_model.dart';

class FirebaseRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get userId {
    final user = _auth.currentUser;
    if (user == null) throw Exception("No user signed in");
    return user.uid;
  }

  //Load the current user's profile (returns null if unavailable)
  Future<UserProfileModel?> getUserProfile() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      final doc = await _firestore.collection('profiles').doc(user.uid).get();
      if (!doc.exists) return null;

      final data = doc.data() ?? {};

      return UserProfileModel(
        username: data['username'] ?? user.email?.split('@').first ?? "Unnamed User",
        description: data['description'] ?? "",
        profileImagePath: data['profileImagePath'] ?? "",
        favoriteGames: List<String>.from(data['favoriteGames'] ?? []),
        favoriteGameGenres: List<String>.from(data['favoriteGameGenres'] ?? []),
      );
    } catch (e) {
      return null;
    }
  }

  //Save user profile
  Future<void> setUserProfile(UserProfileModel profile) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("No user signed in");

    await _firestore.collection('profiles').doc(user.uid).set({
      'username': profile.username,
      'description': profile.description,
      'profileImagePath': profile.profileImagePath,
      'favoriteGames': profile.favoriteGames,
      'favoriteGameGenres': profile.favoriteGameGenres,
    });
  }

  //Uploads profile image to Firebase Storage
  Future<String> uploadProfileImage(File imageFile) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("No user signed in");

    final ref = _storage.ref().child('profile_images/${user.uid}.jpg');
    await ref.putFile(imageFile);
    return await ref.getDownloadURL();
  }
}
