import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Premium dark animated background with floating mauve orbs.
class AnimatedBackground extends StatefulWidget {
  final Widget child;
  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        return Stack(
          fit: StackFit.expand,
          children: [
            // Dark base
            Container(color: AppColors.ink),
            // Top-left mauve orb
            Positioned(
              top: -120 + math.sin(t * math.pi) * 80,
              left: -80 + math.cos(t * math.pi * 0.7) * 60,
              child: Container(
                width: 500,
                height: 500,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.brand.withValues(alpha: 0.22 + t * 0.08),
                      AppColors.brand.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
            // Bottom-right warm orb
            Positioned(
              bottom: -140 + math.sin(t * math.pi * 0.8) * 90,
              right: -100 + math.cos(t * math.pi * 0.6) * 70,
              child: Container(
                width: 600,
                height: 600,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.brand.withValues(alpha: 0.16 + t * 0.06),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            // Center accent orb
            Positioned(
              top: MediaQuery.of(context).size.height * 0.25 +
                  math.sin(t * math.pi * 1.2) * 30,
              left: MediaQuery.of(context).size.width * 0.35 +
                  math.cos(t * math.pi * 0.9) * 25,
              child: Container(
                width: 350,
                height: 350,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.brand.withValues(alpha: 0.10 + t * 0.05),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            child!,
          ],
        );
      },
      child: widget.child,
    );
  }
}
