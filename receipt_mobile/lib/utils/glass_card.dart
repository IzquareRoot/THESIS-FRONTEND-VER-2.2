import 'dart:ui';
import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry padding;
  final List<BoxShadow>? boxShadow;
  final Gradient? borderGradient;

  const GlassCard({
    super.key,
    required this.child,
    this.radius = 24,
    this.padding = const EdgeInsets.all(22),
    this.boxShadow,
    this.borderGradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: boxShadow ??
            [
              BoxShadow(
                color: Colors.deepPurpleAccent.withOpacity(0.13),
                blurRadius: 32,
                offset: const Offset(0, 10),
              ),
            ],
        border: Border.all(
          width: 2.5,
          color: Colors.transparent,
        ),
        gradient: borderGradient,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.14),
              borderRadius: BorderRadius.circular(radius),
              border:
                  Border.all(color: Colors.white.withOpacity(0.18), width: 1.1),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
