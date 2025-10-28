import 'package:commit_crew_project/Views/home_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart'; 
//Import all the views here
import 'Views/auth_page_view.dart';
import 'Models/user_profile_model.dart';
import 'Presenters/edit_profile_presenter.dart';
import 'Presenters/home_page_presenter.dart';
import 'Views/home_page_view.dart';
import 'Views/auth_page_view.dart';
import 'Views/settings_page_view.dart';
import 'Views/profile_page_view.dart';
import 'Views/games_page_view.dart';
import 'Views/reviews_page_view.dart';
import 'Views/edit_profile_view.dart';


const clientId = 'YOUR_CLIENT_ID';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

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
      home: HomePageView(presenter: HomePagePresenter()),
      routes: {
        '/home': (context) => HomePageView(presenter: HomePagePresenter()),
        '/authentication': (context) =>
            const AuthPageView(clientId: clientId,),
        '/settings': (context) =>
            const SettingsPageView(title: 'Settings Page'),
        '/profile': (context) => ProfilePageView(
          title: 'Profile Page',
        ), // ProfileView creates/fetches the user model
        '/edit_profile': (context) {
          // Pass the UserProfileModel via arguments
          final args = ModalRoute.of(context)?.settings.arguments;
          final userProfile = args is UserProfileModel ? args : null;
          return EditProfileView(
            presenter: EditProfilePresenter(
              userProfile: userProfile ?? UserProfileModel(),
              onUpdate: () {}, // view handles setState
            ),
          );
        },
        '/my_games': (context) =>
            const MyGamesPage(title: 'My Games Page', userId: ''),
        '/reviews': (context) => const ReviewsPageView(title: 'Reviews Page'),
      },
    );
  }
}