import 'package:evently_app/ui/intro_screen/intro_screen.dart';
import 'package:flutter/material.dart';

class IntroScreens extends StatelessWidget {
  const IntroScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F9FD),
      body: PageView(
        children: const [
          IntroScreen1(),
          IntroPage(
            imagePath: 'assets/intro1.png',
            title: 'Find Events That Inspire You',
            description:
            'Dive into a world of events crafted to fit your unique interests. Whether you\'re into live music, art workshops, professional networking, or simply discovering new experiences...',
          ),
          IntroPage(
            imagePath: 'assets/intro2.png',
            title: 'Explore More Every Day',
            description:
            'From concerts to community meetups, our curated recommendations help you explore, connect, and enjoy every opportunity around you.',
          ),
        ],
      ),
    );
  }
}

class IntroPage extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;

  const IntroPage({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
      child: Column(
        children: [
          Image.asset('assets/images/intro_logo.png'),

          const SizedBox(height: 30),
          Image.asset(imagePath, height: 300),
          const SizedBox(height: 30),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
          const Spacer(),
          const Icon(
            Icons.arrow_forward,
            size: 32,
            color: Colors.indigo,
          ),
        ],
      ),
    );
  }
}
