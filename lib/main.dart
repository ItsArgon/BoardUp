import 'package:commit_crew_project/Views/home_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart'; 
//Import all the views here

import 'Models/edit_profile_page.dart';
//Import all the views here
import 'Views/home_page.dart';
import 'Views/auth_page.dart';
import 'Views/settings_page.dart';
import 'Views/profile_page.dart';
import 'Views/games_page.dart';
import 'Views/reviews_page.dart';

import 'package:commit_crew_project/Views/auth_page.dart';

const clientId = 'YOUR_CLIENT_ID';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Board Game Nexus Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/authentication',
     
      
      routes: {
        '/home': (context) => const HomePage(title: 'Demo Home Page'),
        '/authentication': (context) => const Auth_Page(title: 'Authentication Page', clientId: clientId,),
        '/settings': (context) => const SettingsPage(title: 'Settings Page'),
        '/profile': (context) => const ProfilePage(title: 'Profile Page'),
        '/editProfile': (context) => const EditProfilePage(title: 'Edit Profile Page'),
        '/myGames': (context) => const GamesPage(title: 'My Games Page'),
        '/reviews': (context) => const ReviewsPage(title: 'Reviews Page'),
      }
    );
  }
}