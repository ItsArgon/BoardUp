import 'package:flutter/material.dart';

import 'Views/home_page_view.dart';
import 'Views/auth_page_view.dart';
import 'Views/settings_page_view.dart';
import 'Views/profile_page_view.dart';
import 'Views/games_page_view.dart';
import 'Views/reviews_page_view.dart';
import 'Views/edit_profile_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Board Game Meet and Play',
      theme: ThemeData.dark(),
      home: const HomePage(title: 'Home Page'),
      routes: {
        '/home': (context) => const HomePage(title: 'Home Page'),
        '/authentication': (context) =>
            const AuthPage(title: 'Authentication Page'),
        '/settings': (context) => const SettingsPage(title: 'Settings Page'),
        '/profile': (context) => const ProfilePage(title: 'Profile Page'),
        '/edit_profile': (context) =>
            const EditProfilePage(title: 'Edit Profile Page'),
        '/my_games': (context) => const GamesPage(title: 'My Games Page'),
        '/reviews': (context) => const ReviewsPage(title: 'Reviews Page'),
      },
    );
  }
}
