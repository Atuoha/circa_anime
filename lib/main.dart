import 'package:flutter/material.dart';
import 'package:circa_anime/screens/circa_screen.dart';

void main() {
  runApp(const CircaAnime());
}

class CircaAnime extends StatelessWidget {
  const CircaAnime({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CircaScreen(),
    );
  }
}
