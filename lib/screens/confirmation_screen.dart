import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/confetti_overlay.dart';

class ConfirmationScreen extends StatefulWidget {
  const ConfirmationScreen({super.key});

  @override
  State<ConfirmationScreen> createState() => _ConfirmationScreenState();
}

class _ConfirmationScreenState extends State<ConfirmationScreen>
    with TickerProviderStateMixin {
  bool _showConfetti = false;
  late AnimationController _check;
  late Animation<double> _checkScale;
  late AnimationController _fade;
  late Animation<double> _fadeAnim;
  int _countdown = 10;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _check = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _checkScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _check, curve: Curves.elasticOut),
    );

    _fade = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnim = CurvedAnimation(parent: _fade, curve: Curves.easeOut);

    Future.delayed(const Duration(milliseconds: 200), () {
      if (!mounted) return;
      _check.forward();
    });
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      setState(() => _showConfetti = true);
      _fade.forward();
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() => _countdown--);
      if (_countdown <= 0) {
        t.cancel();
        _resetAndGoHome();
      }
    });
  }

  void _resetAndGoHome() {
    context.read<CartProvider>().clearCart();
    context.read<OrderProvider>().reset();
    Navigator.of(context).popUntil((r) => r.isFirst);
  }

  @override
  void dispose() {
    _check.dispose();
    _fade.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final order = context.watch<OrderProvider>().currentOrder;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(36),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // ── Animated check ────────────────
                      ScaleTransition(
                        scale: _checkScale,
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                AppColors.success.withValues(alpha: 0.14),
                                AppColors.success.withValues(alpha: 0.03),
                              ],
                            ),
                            border: Border.all(
                              color: AppColors.success,
                              width: 2.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    AppColors.success.withValues(alpha: 0.18),
                                blurRadius: 40,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                          child: const Icon(Icons.check_rounded,
                              size: 58, color: AppColors.success),
                        ),
                      ),
                      const SizedBox(height: 32),

                      FadeTransition(
                        opacity: _fadeAnim,
                        child: Column(
                          children: [
                            const Text(
                              'Order Confirmed!',
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                                color: AppColors.ink,
                                letterSpacing: -0.3,
                              ),
                            ),
                            const SizedBox(height: 28),

                            // ── Order number ──────────────
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 36, vertical: 22),
                              decoration: BoxDecoration(
                                color:
                                    AppColors.brand.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: AppColors.brand
                                      .withValues(alpha: 0.2),
                                  width: 1.5,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    'ORDER NUMBER',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.inkTertiary,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    order?.orderNumber ?? 'BB-0000',
                                    style: const TextStyle(
                                      fontSize: 44,
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.brand,
                                      letterSpacing: 4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 28),

                            // ── Items summary ─────────────
                            if (order != null)
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                      color: AppColors.border, width: 1),
                                ),
                                child: Column(
                                  children: [
                                    ...order.items.map((item) => Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 8),
                                          child: Row(
                                            children: [
                                              Text(
                                                '${item.quantity}x',
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColors.brand,
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Expanded(
                                                child: Text(
                                                  item.menuItem.name,
                                                  style: const TextStyle(
                                                    fontSize: 13,
                                                    color: AppColors.ink,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                'GH₵ ${item.totalPrice.toStringAsFixed(2)}',
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors.ink,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )),
                                    Container(
                                        height: 1,
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 10),
                                        color: AppColors.border),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'TOTAL PAID',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.inkTertiary,
                                            letterSpacing: 1.5,
                                          ),
                                        ),
                                        Text(
                                          'GH₵ ${order.total.toStringAsFixed(2)}',
                                          style: const TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w800,
                                            color: AppColors.brand,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            const SizedBox(height: 24),

                            // Estimated time
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.timer_outlined,
                                    size: 18, color: AppColors.brandDark),
                                const SizedBox(width: 8),
                                const Text(
                                  'Estimated preparation: 5-10 minutes',
                                  style: TextStyle(
                                      fontSize: 14,
                                      color: AppColors.inkSecondary),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Receipt notice
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 12),
                              decoration: BoxDecoration(
                                color:
                                    AppColors.brandSurface,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                    color: AppColors.brandMuted
                                        .withValues(alpha: 0.4)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.receipt_long_rounded,
                                      size: 18, color: AppColors.brand),
                                  const SizedBox(width: 10),
                                  const Text(
                                    'Please keep this number. Your receipt is printing.',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppColors.brandDark,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 28),

                            Text(
                              'Returning to home in $_countdown seconds…',
                              style: const TextStyle(
                                  fontSize: 12, color: AppColors.inkTertiary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          ConfettiOverlay(show: _showConfetti),
        ],
      ),
    );
  }
}
