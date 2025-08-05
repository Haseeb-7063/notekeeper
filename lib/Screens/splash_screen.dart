import 'package:flutter/material.dart';
import 'dart:async';
import 'package:note_keeper/screens/HomeScreen.dart'; // Make sure HomeScreen is imported

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Set a delay for 2 seconds, then navigate to HomeScreen
    Timer(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Set the background color to black
      body: Center(
        child: Image.asset(
          'assets/SplashScreen.png',  // Reference to your image in assets
          width: MediaQuery.of(context).size.width,  // Full screen width
          height: MediaQuery.of(context).size.height, // Full screen height
          fit: BoxFit.cover,  // This makes the image fill the screen and cover the entire area
        ),
      ),
    );
  }
}
