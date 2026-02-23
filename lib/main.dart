import 'package:flutter/material.dart';
import 'package:social_media_app/theme/anime_theme.dart';
import 'package:social_media_app/screens/home_screen.dart';

void main() {
  runApp(const OtakuVerse());
}

class OtakuVerse extends StatelessWidget {
  const OtakuVerse({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: animeTheme.theme,
      home: HomeScreen(),
    );
  }
}