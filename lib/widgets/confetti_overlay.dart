import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Celebration confetti with varied shapes, rotation, and fade-out.
class ConfettiOverlay extends StatefulWidget {
  final bool show;
  final VoidCallback? onComplete;

  const ConfettiOverlay({super.key, required this.show, this.onComplete});

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<_Particle> _particles;
  final Random _rng = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    _particles = _generate();
    if (widget.show) {
      _controller.forward().then((_) => widget.onComplete?.call());
    }
  }

  @override
  void didUpdateWidget(ConfettiOverlay old) {
    super.didUpdateWidget(old);
    if (widget.show && !old.show) {
      _particles = _generate();
      _controller.reset();
      _controller.forward().then((_) => widget.onComplete?.call());
    }
  }

  List<_Particle> _generate() {
    const colors = [
      AppColors.brand,
      AppColors.brandLight,
      AppColors.brandMuted,
      AppColors.success,
      Color(0xFFFFD700),
      Color(0xFF60A5FA),
      Color(0xFFFF8A80),
    ];
    return List.generate(50, (_) {
      return _Particle(
        x: _rng.nextDouble(),
        startY: -0.05 - _rng.nextDouble() * 0.35,
        speed: 0.4 + _rng.nextDouble() * 0.9,
        size: 5 + _rng.nextDouble() * 9,
        aspectRatio: 0.4 + _rng.nextDouble() * 0.6,
        color: colors[_rng.nextInt(colors.length)],
        rotation: _rng.nextDouble() * 2 * pi,
        rotationSpeed: (_rng.nextDouble() - 0.5) * 8,
        wobble: (_rng.nextDouble() - 0.5) * 0.18,
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.show) return const SizedBox.shrink();
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return IgnorePointer(
          child: CustomPaint(
            size: Size.infinite,
            painter: _ConfettiPainter(
              particles: _particles,
              progress: _controller.value,
            ),
          ),
        );
      },
    );
  }
}

class _Particle {
  final double x, startY, speed, size, aspectRatio, rotation, rotationSpeed, wobble;
  final Color color;

  _Particle({
    required this.x,
    required this.startY,
    required this.speed,
    required this.size,
    required this.aspectRatio,
    required this.color,
    required this.rotation,
    required this.rotationSpeed,
    required this.wobble,
  });
}

class _ConfettiPainter extends CustomPainter {
  final List<_Particle> particles;
  final double progress;

  _ConfettiPainter({required this.particles, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final y = p.startY + progress * p.speed * 1.6;
      final x = p.x + sin(progress * 6 * pi + p.rotation) * p.wobble;
      final fade = Curves.easeIn.transform((1.0 - progress).clamp(0.0, 1.0));

      if (y > 1.15 || fade <= 0) continue;

      final paint = Paint()
        ..color = p.color.withValues(alpha: fade * 0.85)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(x * size.width, y * size.height);
      canvas.rotate(p.rotation + progress * p.rotationSpeed);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset.zero,
            width: p.size,
            height: p.size * p.aspectRatio,
          ),
          const Radius.circular(1.5),
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.progress != progress;
}
