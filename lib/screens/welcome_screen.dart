import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/animated_background.dart';
import 'category_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entrance;
  late final AnimationController _float;
  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;
  late final Animation<double> _hintFade;

  // ── Bubble-pop controllers ──────────────────────────────
  late final AnimationController _pop;
  late final Animation<double> _popScale;
  late final Animation<double> _popOpacity;
  bool _isPopping = false;

  // Particles for the burst effect
  final List<_BubbleParticle> _particles = [];
  late final AnimationController _particleController;

  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
    _float = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);

    _logoFade = CurvedAnimation(
      parent: _entrance,
      curve: const Interval(0.0, 0.35, curve: Curves.easeOut),
    );
    _logoScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOutBack),
      ),
    );
    _hintFade = CurvedAnimation(
      parent: _entrance,
      curve: const Interval(0.5, 0.85, curve: Curves.easeOut),
    );

    // Pop animation: logo inflates then bursts
    _pop = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _popScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 1.3)
            .chain(CurveTween(curve: Curves.easeOutCubic)),
        weight: 60,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.3, end: 2.0)
            .chain(CurveTween(curve: Curves.easeInCubic)),
        weight: 40,
      ),
    ]).animate(_pop);

    _popOpacity = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 55),
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 0.0)
            .chain(CurveTween(curve: Curves.easeOutCubic)),
        weight: 45,
      ),
    ]).animate(_pop);

    // Particle burst controller
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    // Generate random bubble particles
    final rng = math.Random();
    for (int i = 0; i < 14; i++) {
      final angle = (i / 14) * 2 * math.pi + rng.nextDouble() * 0.4;
      _particles.add(_BubbleParticle(
        angle: angle,
        speed: 120 + rng.nextDouble() * 180,
        size: 8 + rng.nextDouble() * 20,
        opacity: 0.5 + rng.nextDouble() * 0.5,
      ));
    }

    _entrance.forward();
  }

  @override
  void dispose() {
    _entrance.dispose();
    _float.dispose();
    _pop.dispose();
    _particleController.dispose();
    super.dispose();
  }

  void _startOrder() {
    if (_isPopping) return; // prevent double-tap
    setState(() => _isPopping = true);

    // Stop the idle floating
    _float.stop();

    // Start the pop + particles together
    _pop.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _particleController.forward();
    });

    // Wait for full pop + particles to finish, then navigate
    Future.delayed(const Duration(milliseconds: 1100), () {
      if (!mounted) return;
      Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const CategoryScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curvedAnim =
                CurvedAnimation(parent: animation, curve: Curves.easeInOutCubic);
            return FadeTransition(
              opacity: curvedAnim,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.02),
                  end: Offset.zero,
                ).animate(curvedAnim),
                child: child,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 500),
        ),
      );
      // Reset pop state for when user comes back
      Future.delayed(const Duration(milliseconds: 550), () {
        if (!mounted) return;
        _pop.reset();
        _particleController.reset();
        _float.repeat(reverse: true);
        setState(() => _isPopping = false);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ink,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _startOrder,
        child: AnimatedBackground(
          child: SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(flex: 3),

                  // ── Logo with bounce + bubble pop ────────
                  SizedBox(
                    width: 320,
                    height: 320,
                    child: Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.none,
                      children: [
                        // Particle burst layer (behind logo initially, then visible)
                        AnimatedBuilder(
                          animation: _particleController,
                          builder: (context, _) {
                            return CustomPaint(
                              size: const Size(320, 320),
                              painter: _BubbleParticlePainter(
                                particles: _particles,
                                progress: _particleController.value,
                                color: AppColors.brand,
                              ),
                            );
                          },
                        ),

                        // Logo
                        AnimatedBuilder(
                          animation: Listenable.merge([_float, _pop]),
                          builder: (context, child) {
                            final bounce = _isPopping
                                ? 0.0
                                : math.sin(_float.value * math.pi) * 20;
                            final glow = _isPopping
                                ? 0.0
                                : 0.25 +
                                    math.sin(_float.value * math.pi) * 0.15;
                            final scale =
                                _isPopping ? _popScale.value : 1.0;
                            final opacity =
                                _isPopping ? _popOpacity.value : 1.0;

                            return Transform.translate(
                              offset: Offset(0, -bounce),
                              child: Opacity(
                                opacity: opacity,
                                child: Transform.scale(
                                  scale: scale,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      boxShadow: glow > 0
                                          ? [
                                              BoxShadow(
                                                color: AppColors.brand
                                                    .withValues(alpha: glow),
                                                blurRadius: 80,
                                                spreadRadius: 20,
                                              ),
                                            ]
                                          : null,
                                    ),
                                    child: child,
                                  ),
                                ),
                              ),
                            );
                          },
                          child: FadeTransition(
                            opacity: _logoFade,
                            child: ScaleTransition(
                              scale: _logoScale,
                              child: SizedBox(
                                width: 220,
                                height: 220,
                                child: Image.asset(
                                  'assets/images/logo.png',
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(flex: 2),

                  // ── Subtle hint with animated opacity ───
                  AnimatedBuilder(
                    animation: _pop,
                    builder: (context, child) {
                      return Opacity(
                        opacity: _isPopping ? (1.0 - _pop.value) : 1.0,
                        child: child,
                      );
                    },
                    child: FadeTransition(
                      opacity: _hintFade,
                      child: _AnimatedHint(),
                    ),
                  ),

                  const Spacer(flex: 1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Bubble particle data ──────────────────────────────────
class _BubbleParticle {
  final double angle;
  final double speed;
  final double size;
  final double opacity;

  const _BubbleParticle({
    required this.angle,
    required this.speed,
    required this.size,
    required this.opacity,
  });
}

// ── Custom painter for the burst particles ────────────────
class _BubbleParticlePainter extends CustomPainter {
  final List<_BubbleParticle> particles;
  final double progress;
  final Color color;

  _BubbleParticlePainter({
    required this.particles,
    required this.progress,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (progress == 0) return;
    final center = Offset(size.width / 2, size.height / 2);

    for (final p in particles) {
      final dist = p.speed * Curves.easeOut.transform(progress);
      final dx = center.dx + math.cos(p.angle) * dist;
      final dy = center.dy + math.sin(p.angle) * dist;
      final alpha = p.opacity * (1.0 - Curves.easeIn.transform(progress));
      final radius = p.size * (1.0 - progress * 0.4);

      if (alpha <= 0 || radius <= 0) continue;

      // Translucent bubble circle
      final paint = Paint()
        ..color = color.withValues(alpha: alpha * 0.6)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(dx, dy), radius, paint);

      // Bright rim
      final rimPaint = Paint()
        ..color = Colors.white.withValues(alpha: alpha * 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;
      canvas.drawCircle(Offset(dx, dy), radius, rimPaint);

      // Highlight dot
      final highlightPaint = Paint()
        ..color = Colors.white.withValues(alpha: alpha * 0.9)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(
        Offset(dx - radius * 0.3, dy - radius * 0.3),
        radius * 0.2,
        highlightPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_BubbleParticlePainter old) => old.progress != progress;
}

/// Pulsing "TAP ANYWHERE TO BEGIN" hint text.
class _AnimatedHint extends StatefulWidget {
  @override
  State<_AnimatedHint> createState() => _AnimatedHintState();
}

class _AnimatedHintState extends State<_AnimatedHint>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, child) {
        return Opacity(
          opacity: 0.3 + _pulse.value * 0.4,
          child: child,
        );
      },
      child: const Text(
        'TAP ANYWHERE TO BEGIN',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Colors.white,
          letterSpacing: 4,
        ),
      ),
    );
  }
}
