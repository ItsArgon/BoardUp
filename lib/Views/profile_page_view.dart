import 'dart:io';
import 'package:flutter/material.dart';
import '../Models/user_profile_model.dart';
import '../Presenters/edit_profile_presenter.dart';
import 'edit_profile_view.dart';

class ProfilePageView extends StatefulWidget {
  const ProfilePageView({super.key, required String title});

  @override
  State<ProfilePageView> createState() => _ProfilePageViewState();
}

class _ProfilePageViewState extends State<ProfilePageView> {
  late UserProfileModel _userProfile;
  late EditProfilePresenter _presenter;

  @override
  void initState() {
    super.initState();

    _userProfile = UserProfileModel(
      username: "",
      description: "",
      profileImagePath: "",
      favoriteGames: [""],
      favoriteGameGenres: [""],
    );

    _presenter = EditProfilePresenter(
      userProfile: _userProfile,
      onUpdate: () => setState(() {}), //keep view in sync
    );
  }

  void _openEditor() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfileView(presenter: _presenter),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _openEditor,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: _userProfile.profileImagePath.isNotEmpty
                    ? FileImage(File(_userProfile.profileImagePath))
                    : const AssetImage('images/default_avatar.png')
                        as ImageProvider,
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                _userProfile.username,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Center(child: Text(_userProfile.description)),
            const SizedBox(height: 24),

            const Text(
              "Favorite Games",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Wrap(
              spacing: 8,
              children:
                  _userProfile.favoriteGames.map((g) => Chip(label: Text(g))).toList(),
            ),
            const SizedBox(height: 24),

            const Text(
              "Favorite Genres",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Wrap(
              spacing: 8,
              children:
                  _userProfile.favoriteGameGenres.map((g) => Chip(label: Text(g))).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
