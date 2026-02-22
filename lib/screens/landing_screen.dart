import 'dart:async';
import 'package:flutter/material.dart';
import 'login_screen.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  @override
  void initState() {
    super.initState();

    // Wait 3 seconds then navigate
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🌲 Forest Background
          SizedBox.expand(
            child: Image.asset(
              "assets/images/landing-background.png",
              fit: BoxFit.cover,
            ),
          ),

          // Optional dark overlay for better logo visibility
          Container(color: Colors.black.withOpacity(0.25)),

          // 🧭 Center Logo
          Center(
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Image.asset("assets/images/logo.png", width: 120),
            ),
          ),
        ],
      ),
    );
  }
}
