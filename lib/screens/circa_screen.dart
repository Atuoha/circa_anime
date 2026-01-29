import 'dart:math';
import 'package:flutter/material.dart';
import 'package:circa_anime/widgets/orbital_item.dart';
import 'package:circa_anime/widgets/center_hub.dart';
import 'package:circa_anime/widgets/focus_tooltip.dart';
import 'package:circa_anime/widgets/dotted_background.dart';
import 'package:circa_anime/widgets/circle_button.dart';
import 'package:circa_anime/widgets/pill_button.dart';

class CircaScreen extends StatefulWidget {
  const CircaScreen({super.key});

  @override
  State<CircaScreen> createState() => CircaScreenState();
}

class CircaScreenState extends State<CircaScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController rotationController;
  final double orbitRadius = 135;
  final int itemCount = 8;
  int? focusedIndex;

  final List<Color> glowColors = [
    Colors.red,
    Colors.purple,
    Colors.orange,
    Colors.cyan,
    Colors.green,
    Colors.indigo,
    Colors.pink,
    Colors.lime,
  ];

  @override
  void initState() {
    super.initState();
    rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 45),
    )..repeat();
  }

  @override
  void dispose() {
    rotationController.dispose();
    super.dispose();
  }

  void onItemTap(int index) {
    setState(() => focusedIndex = index);
    rotationController.stop();
  }

  void resetFocus() {
    setState(() => focusedIndex = null);
    rotationController.repeat();
  }

  IconData iconForOrbit(double radius, int index) {
    final tier = (radius / 60).floor();
    switch (tier) {
      case 0:
        return Icons.star;
      case 1:
        return Icons.local_fire_department;
      default:
        final icons = [
          Icons.shield,
          Icons.favorite,
          Icons.whatshot,
          Icons.ac_unit,
        ];
        return icons[index % icons.length];
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final center = Offset(size.width / 2, size.height / 2);

    return GestureDetector(
      onTap: focusedIndex != null ? resetFocus : null,
      child: Scaffold(
        backgroundColor: const Color(0xFF0B0B0C),
        body: Stack(
          children: [
            const DottedBackground(),
            Positioned(
              top: 56,
              left: 24,
              child: Row(
                children: const [
                  Text(
                    "Circa",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(Icons.expand_more, color: Colors.white),
                ],
              ),
            ),
            AnimatedBuilder(
              animation: rotationController,
              builder: (_, __) {
                final rotationAngle = rotationController.value * 2 * pi;
                final offsets = List.generate(itemCount, (i) {
                  final baseAngle = (2 * pi / itemCount) * i;
                  final angle = baseAngle + rotationAngle;
                  return Offset(
                    orbitRadius * cos(angle),
                    orbitRadius * sin(angle),
                  );
                });

                final itemWidgets = List<Widget>.generate(itemCount, (i) {
                  final offset = offsets[i];
                  final isFocused = focusedIndex == i;
                  final targetLeft = center.dx + offset.dx - 28;
                  final targetTop = center.dy + offset.dy - 28;
                  final left = isFocused ? center.dx - 46.0 + 18.0 : targetLeft;
                  final top = isFocused ? center.dy - 46.0 + 18.0 : targetTop;
                  final itemSize = isFocused ? 92.0 : 56.0;
                  final scale = isFocused ? 1.0 : 1.0;

                  return AnimatedPositioned(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOutCubic,
                    left: left,
                    top: top,
                    width: itemSize,
                    height: itemSize,
                    child: AnimatedScale(
                      scale: scale,
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeOutCubic,
                      child: OrbitalItem(
                        index: i,
                        focused: isFocused,
                        onTap: () => onItemTap(i),
                        icon: iconForOrbit(orbitRadius, i),
                        glowColor: glowColors[i % glowColors.length],
                        size: itemSize,
                        isCenter: isFocused,
                      ),
                    ),
                  );
                });

                Widget? tooltip;
                if (focusedIndex != null) {
                  final focusedOffset = offsets[focusedIndex!];
                  final tooltipLeft = center.dx + focusedOffset.dx - 40;
                  final tooltipTop = center.dy + focusedOffset.dy - 70;
                  tooltip = Positioned(
                    left: tooltipLeft,
                    top: tooltipTop,
                    child: FocusTooltip(label: "Item ${focusedIndex! + 1}"),
                  );
                }

                return Stack(
                  children: [
                    ...itemWidgets,
                    if (tooltip != null) tooltip,
                  ],
                );
              },
            ),
            if (focusedIndex == null)
              Positioned(
                left: center.dx - 46,
                top: center.dy - 46,
                child: const CenterHub(),
              ),
            Positioned(
              bottom: 32,
              left: 24,
              child: CircleButton(icon: Icons.close),
            ),
            Positioned(
              bottom: 32,
              left: size.width / 2 - 44,
              child: PillButton(label: "Edit"),
            ),
            Positioned(
              bottom: 32,
              right: 24,
              child: CircleButton(icon: Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
