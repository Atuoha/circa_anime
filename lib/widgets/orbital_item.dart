import 'package:flutter/material.dart';

class OrbitalItem extends StatelessWidget {
  final int index;
  final bool focused;
  final VoidCallback onTap;
  final IconData icon;
  final Color glowColor;
  final double size;
  final bool isCenter;

  const OrbitalItem({
    super.key,
    required this.index,
    required this.focused,
    required this.onTap,
    required this.icon,
    required this.glowColor,
    required this.size,
    required this.isCenter,
  });

  @override
  Widget build(BuildContext context) {
    final gradient = RadialGradient(
      colors: [
        glowColor.withOpacity(isCenter ? 0.95 : 0.18),
        Colors.black.withOpacity(0.6),
      ],
      radius: isCenter ? 0.9 : 1.1,
      center: const Alignment(-0.2, -0.2),
    );

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: gradient,
          boxShadow: [
            BoxShadow(
              color: isCenter
                  ? glowColor.withOpacity(0.85)
                  : Colors.black.withOpacity(0.6),
              blurRadius: isCenter ? 32 : 14,
              spreadRadius: isCenter ? 8 : 0,
            ),
          ],
        ),
        child: Center(
          child: Icon(
            icon,
            size: isCenter ? 36 : 18,
            color: Colors.white.withOpacity(0.95),
          ),
        ),
      ),
    );
  }
}
