import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart';
import '../theme/app_colors.dart';
import 'payment_processing_screen.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen>
    with SingleTickerProviderStateMixin {
  PaymentNetwork? _network;
  late AnimationController _anim;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  void _pay() {
    if (_network == null) return;
    final cart = context.read<CartProvider>();
    final orderProv = context.read<OrderProvider>();
    orderProv.selectNetwork(_network!);

    final order = Order(
      orderId: DateTime.now().millisecondsSinceEpoch.toString(),
      orderNumber: cart.generateOrderNumber(),
      items: List.from(cart.items),
      subtotal: cart.subtotal,
      tax: cart.tax,
      total: cart.total,
      paymentNetwork: _network!,
      status: OrderStatus.processing,
      createdAt: DateTime.now(),
    );
    orderProv.setOrder(order);

    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, a, __) => const PaymentProcessingScreen(),
        transitionsBuilder: (_, a, __, child) => FadeTransition(
          opacity: CurvedAnimation(parent: a, curve: Curves.easeInOut),
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final fade = CurvedAnimation(parent: _anim, curve: Curves.easeOut);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: FadeTransition(
          opacity: fade,
          child: Column(
            children: [
              // ── Header ─────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 16, 28, 0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(14),
                          border:
                              Border.all(color: AppColors.border, width: 1),
                        ),
                        child: const Icon(Icons.arrow_back_rounded,
                            color: AppColors.inkSecondary, size: 22),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Text(
                      'Payment',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Body ──────────────────────────
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Phone icon with glow
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  AppColors.brandMuted.withValues(alpha: 0.25),
                                  AppColors.brandMuted.withValues(alpha: 0.05),
                                ],
                              ),
                              border: Border.all(
                                  color: AppColors.brandMuted.withValues(alpha: 0.3),
                                  width: 1),
                            ),
                            child: const Icon(Icons.phone_android_rounded,
                                size: 38, color: AppColors.brand),
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            'Mobile Money Payment',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Select your mobile money network',
                            style: TextStyle(
                                fontSize: 14, color: AppColors.inkTertiary),
                          ),
                          const SizedBox(height: 36),

                          // Network cards
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _NetworkCard(
                                label: 'MTN MoMo',
                                color: AppColors.mtnYellow,
                                icon: Icons.account_balance_wallet_rounded,
                                selected:
                                    _network == PaymentNetwork.mtnMomo,
                                onTap: () => setState(
                                    () => _network = PaymentNetwork.mtnMomo),
                              ),
                              const SizedBox(width: 18),
                              _NetworkCard(
                                label: 'Vodafone Cash',
                                color: AppColors.vodafoneRed,
                                icon: Icons.account_balance_wallet_rounded,
                                selected:
                                    _network == PaymentNetwork.vodafoneCash,
                                onTap: () => setState(() =>
                                    _network = PaymentNetwork.vodafoneCash),
                              ),
                              const SizedBox(width: 18),
                              _NetworkCard(
                                label: 'AirtelTigo',
                                color: AppColors.airtelBlue,
                                icon: Icons.account_balance_wallet_rounded,
                                selected:
                                    _network == PaymentNetwork.airtelTigo,
                                onTap: () => setState(() =>
                                    _network = PaymentNetwork.airtelTigo),
                              ),
                            ],
                          ),
                          const SizedBox(height: 40),

                          // Total row
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 28, vertical: 18),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                  color: AppColors.border, width: 1),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'TOTAL AMOUNT',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.inkTertiary,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                                Text(
                                  'GH₵ ${cart.total.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.brand,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 36),

                          // Pay button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _network != null ? _pay : null,
                              style: ElevatedButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 18),
                                disabledBackgroundColor: AppColors.surfaceAlt,
                                disabledForegroundColor: AppColors.inkDisabled,
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.lock_rounded, size: 18),
                                  SizedBox(width: 10),
                                  Text('Pay Now',
                                      style: TextStyle(fontSize: 16)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────
// Network Selection Card
// ─────────────────────────────────────────────────────
class _NetworkCard extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _NetworkCard({
    required this.label,
    required this.color,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 180,
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
        decoration: BoxDecoration(
          color: selected
              ? color.withValues(alpha: 0.10)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected ? color : AppColors.border,
            width: selected ? 2 : 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: color.withValues(alpha: 0.18),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    color.withValues(alpha: 0.22),
                    color.withValues(alpha: 0.05),
                  ],
                ),
                border: Border.all(
                    color: color.withValues(alpha: 0.2), width: 1),
              ),
              child: Icon(icon, color: color, size: 26),
            ),
            const SizedBox(height: 14),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? AppColors.ink : AppColors.inkSecondary,
              ),
            ),
            if (selected) ...[
              const SizedBox(height: 10),
              Icon(Icons.check_circle_rounded, color: color, size: 22),
            ],
          ],
        ),
      ),
    );
  }
}
