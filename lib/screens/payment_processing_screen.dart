import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/order_provider.dart';
import '../theme/app_colors.dart';
import 'confirmation_screen.dart';

class PaymentProcessingScreen extends StatefulWidget {
  const PaymentProcessingScreen({super.key});

  @override
  State<PaymentProcessingScreen> createState() =>
      _PaymentProcessingScreenState();
}

class _PaymentProcessingScreenState extends State<PaymentProcessingScreen>
    with TickerProviderStateMixin {
  late AnimationController _spin;
  late AnimationController _pulse;
  late Animation<double> _pulseAnim;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _spin = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _pulse, curve: Curves.easeInOut),
    );

    _startPayment();
  }

  Future<void> _startPayment() async {
    final orderProv = context.read<OrderProvider>();
    try {
      final ok = await orderProv.processPayment();
      if (!mounted) return;
      if (ok) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (_, a, __) => const ConfirmationScreen(),
            transitionsBuilder: (_, a, __, child) => FadeTransition(
              opacity: CurvedAnimation(parent: a, curve: Curves.easeInOut),
              child: child,
            ),
            transitionDuration: const Duration(milliseconds: 400),
          ),
        );
      } else {
        setState(() => _failed = true);
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _failed = true);
    }
  }

  void _retry() {
    setState(() => _failed = false);
    _startPayment();
  }

  void _cancel() {
    context.read<OrderProvider>().reset();
    Navigator.of(context)
      ..pop()
      ..pop();
  }

  @override
  void dispose() {
    _spin.dispose();
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Padding(
              padding: const EdgeInsets.all(36),
              child: _failed ? _buildFailed() : _buildProcessing(),
            ),
          ),
        ),
      ),
    );
  }

  // ── Processing ───────────────────────────────────
  Widget _buildProcessing() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedBuilder(
          animation: _pulseAnim,
          builder: (_, child) =>
              Transform.scale(scale: _pulseAnim.value, child: child),
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.brand.withValues(alpha: 0.12),
                  AppColors.brand.withValues(alpha: 0.03),
                ],
              ),
              border: Border.all(
                color: AppColors.brand.withValues(alpha: 0.25),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.brand.withValues(alpha: 0.12),
                  blurRadius: 40,
                  spreadRadius: 8,
                ),
              ],
            ),
            child: Center(
              child: AnimatedBuilder(
                animation: _spin,
                builder: (_, child) => Transform.rotate(
                  angle: _spin.value * 6.28,
                  child: child,
                ),
                child: const Icon(Icons.sync_rounded,
                    size: 44, color: AppColors.brand),
              ),
            ),
          ),
        ),
        const SizedBox(height: 40),
        const Text(
          'Processing Payment…',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Waiting for payment confirmation',
          style: TextStyle(fontSize: 14, color: AppColors.inkTertiary),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.brand.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(14),
            border:
                Border.all(color: AppColors.brand.withValues(alpha: 0.2)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.info_outline_rounded,
                  color: AppColors.brand, size: 18),
              const SizedBox(width: 10),
              const Text(
                'Please approve the payment on the merchant phone.',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.brand,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Failed ───────────────────────────────────────
  Widget _buildFailed() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                AppColors.error.withValues(alpha: 0.14),
                AppColors.error.withValues(alpha: 0.03),
              ],
            ),
            border: Border.all(
                color: AppColors.error.withValues(alpha: 0.2), width: 1),
          ),
          child: const Icon(Icons.error_outline_rounded,
              size: 48, color: AppColors.error),
        ),
        const SizedBox(height: 32),
        const Text(
          'Payment Failed',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'We could not process your payment.\nPlease try again.',
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 14, color: AppColors.inkTertiary, height: 1.6),
        ),
        const SizedBox(height: 40),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _retry,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Try Again'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: _cancel,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: const BorderSide(color: AppColors.error, width: 1.5),
              foregroundColor: AppColors.error,
            ),
            child: const Text('Cancel Transaction'),
          ),
        ),
      ],
    );
  }
}
