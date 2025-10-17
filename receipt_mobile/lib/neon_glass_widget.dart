import 'dart:ui';
import 'package:flutter/material.dart';

/// Glassmorphic neon card, for panels/stat boxes/containers.
class NeonGlassCard extends StatelessWidget {
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry padding;

  const NeonGlassCard({
    Key? key,
    required this.child,
    this.radius = 26,
    this.padding = const EdgeInsets.all(16),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Stack(
        children: [
          // Frosted glass blur
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18.0, sigmaY: 18.0),
            child: Container(),
          ),
          // Glass and neon border/shadow
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(radius),
              border: Border.all(
                color: Colors.white.withOpacity(0.22),
                width: 1.6,
              ),
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.08),
                  Colors.white.withOpacity(0.025)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.cyanAccent.withOpacity(0.18),
                  blurRadius: 24,
                  spreadRadius: 6,
                  offset: Offset(0, 8),
                ),
                BoxShadow(
                  color: Colors.pinkAccent.withOpacity(0.12),
                  blurRadius: 22,
                  spreadRadius: 8,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            padding: padding,
            child: child,
          ),
        ],
      ),
    );
  }
}

/// Neon-glow floating action button (FAB).
Widget neonFab(BuildContext context, VoidCallback onPressed) {
  return Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.cyanAccent, Colors.purpleAccent, Colors.pinkAccent],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(
          color: Colors.blueAccent.withOpacity(0.36),
          blurRadius: 36,
          spreadRadius: 8,
          offset: Offset(0, 9),
        ),
        BoxShadow(
          color: Colors.pinkAccent.withOpacity(0.28),
          blurRadius: 18,
          spreadRadius: 8,
        ),
      ],
    ),
    child: FloatingActionButton(
      onPressed: onPressed,
      backgroundColor: Colors.transparent,
      elevation: 0,
      shape: const CircleBorder(),
      child: const Icon(Icons.add, size: 36, color: Colors.white),
    ),
  );
}

/// Neon-glow category/icon button.
Widget neonCategoryIcon(IconData icon, Color color) {
  return Container(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: LinearGradient(
        colors: [color.withOpacity(0.85), Colors.white.withOpacity(0.16)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      boxShadow: [
        BoxShadow(
          color: color.withOpacity(0.44),
          blurRadius: 18,
          spreadRadius: 3,
        )
      ],
    ),
    padding: const EdgeInsets.all(13),
    child: Icon(icon, color: Colors.white, size: 26),
  );
}

/// Neon color palette, good for charts and glows.
const List<Color> neonBarColors = [
  Colors.pinkAccent,
  Colors.cyanAccent,
  Colors.amberAccent,
  Colors.deepPurpleAccent,
  Colors.greenAccent,
  Colors.blueAccent,
  Colors.tealAccent,
  Colors.redAccent,
];
