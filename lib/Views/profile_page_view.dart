import 'dart:io';
import 'package:flutter/material.dart';
import '../Presenters/profile_page_presenter.dart';
import '../profile_page_repository.dart';

//Profile Page View (works with or without Firebase)
class ProfilePageView extends StatefulWidget {
  const ProfilePageView({super.key, required String title});

  @override
  State<ProfilePageView> createState() => _ProfilePageViewState();
}

class _ProfilePageViewState extends State<ProfilePageView> {
  late final ProfilePagePresenter _presenter;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _presenter = ProfilePagePresenter(
      onProfileUpdated: () => setState(() {}),
      repository: FirebaseProfilePageRepository(),
    );
    _initializeProfile();
  }

  Future<void> _initializeProfile() async {
    setState(() => _isLoading = true);
    await _presenter.loadUserProfile();
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_presenter.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              await _presenter.openEditProfile(context);
              await _initializeProfile(); //Refresh after edit
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _initializeProfile,
        child: Center(
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(24.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  //Profile Image
                  CircleAvatar(
                    radius: 60,
                    backgroundImage:
                        _presenter.profileImagePath != null &&
                                _presenter.profileImagePath!.isNotEmpty
                            ? _presenter.profileImagePath!.startsWith('http')
                                ? NetworkImage(_presenter.profileImagePath!)
                                : FileImage(File(_presenter.profileImagePath!))
                                    as ImageProvider
                            : const AssetImage('images/default_avatar.png'),
                  ),
                  const SizedBox(height: 16),

                  //Username
                  Text(
                    _presenter.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),

                  //Email
                  Text(
                    _presenter.email,
                    style: TextStyle(color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),

                  //Description
                  Text(
                    _presenter.description.isNotEmpty
                        ? _presenter.description
                        : "No description provided.",
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 32),

                  //Favorite Games
                  _buildChipSection(
                    context,
                    title: "Favorite Games",
                    items: _presenter.favoriteGames,
                    emptyText: "No games added yet.",
                  ),
                  const SizedBox(height: 32),

                  //Favorite Genres (Toggle-based board game genres)
                  _buildChipSection(
                    context,
                    title: "Favorite Board Game Genres",
                    items: _presenter.favoriteGameGenres,
                    emptyText: "No genres selected yet.",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  //Builds a section with wrapped chips that adjust to screen width
  Widget _buildChipSection(
    BuildContext context, {
    required String title,
    required List<String> items,
    required String emptyText,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final chipBackground = theme.brightness == Brightness.dark
        ? colorScheme.primaryContainer.withOpacity(0.3)
        : colorScheme.primaryContainer;
    final chipTextColor = colorScheme.onPrimaryContainer;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        items.isEmpty
            ? Text(emptyText,
                style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface.withOpacity(0.6)))
            : Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: items
                    .map(
                      (item) => Chip(
                        label: Text(
                          item,
                          style: TextStyle(
                            color: chipTextColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        backgroundColor: chipBackground,
                        side: BorderSide(
                          color: colorScheme.secondary.withOpacity(0.6),
                        ),
                        labelPadding:
                            const EdgeInsets.symmetric(horizontal: 8),
                      ),
                    )
                    .toList(),
              ),
      ],
    );
  }
}