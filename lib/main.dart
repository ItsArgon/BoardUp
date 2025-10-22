import 'package:commit_crew_project/Views/home_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart'; 
//Import all the views here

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
      initialRoute: '/',
      routes: {
        '/home': (context) => const HomePage(title: 'Demo Home Page'),
        '/': (context) => Auth_Page(clientId: clientId),
        
      }
    );
  }
}