import 'package:flutter/material.dart';

class CenterHub extends StatelessWidget {
  const CenterHub({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      height: 92,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [
            Color(0xFFFFE08A),
            Color(0xFFB57B1E),
          ],
          radius: 0.9,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.amber.withOpacity(0.9),
            blurRadius: 32,
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.local_fire_department,
          color: Colors.white,
          size: 40,
        ),
      ),
    );
  }
}
