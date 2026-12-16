import 'package:flutter/material.dart';

// PROFILE SCREEN

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 29),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 30),

          Center(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 55,
                  backgroundImage:
                      AssetImage('assets/images/naja.jpeg'),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Fathima Naja KM",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            "About Me",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "I am Fathima Naja KM. I have completed Plus Two "
            "and currently learning Flutter Development at Dewroute.",
            style: TextStyle(fontSize: 15),
          ),

          const SizedBox(height: 25),

          const Text(
            "My Skills",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text("HTML"),
          const Text("CSS"),
          const Text("JavaScript"),
          const Text("Flutter"),
          const Text("Dart"),
        ],
      ),
    );
  }
}
