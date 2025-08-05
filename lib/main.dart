import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/note_provider.dart';
import 'screens/splash_screen.dart';  // Import the SplashScreen
import 'screens/HomeScreen.dart';   // Import the HomeScreen

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => NoteProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes Keeper',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: SplashScreen(),  // Show SplashScreen as the home widget
      debugShowCheckedModeBanner: false,  // Hide the debug banner
    );
  }
}
