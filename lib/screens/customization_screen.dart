import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/menu_data.dart';
import '../models/models.dart';
import '../providers/cart_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/segmented_selector.dart';

class CustomizationScreen extends StatefulWidget {
  final MenuItem menuItem;
  final CartItem? existingCartItem;
  const CustomizationScreen({
    super.key,
    required this.menuItem,
    this.existingCartItem,
  });

  bool get isEditing => existingCartItem != null;

  @override
  State<CustomizationScreen> createState() => _CustomizationScreenState();
}

class _CustomizationScreenState extends State<CustomizationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _anim;

  // Drinks (Milk Tea / Iced Tea / HQ Special / Milkshakes)
  SugarLevel _sugar = SugarLevel.fifty;
  IceLevel _ice = IceLevel.regular;
  CupSize _cup = CupSize.small;
  late List<Topping> _bobaToppings;

  // Shawarma
  ShawarmaSize _shawarmaSize = ShawarmaSize.small;
  SpiceLevel _spice = SpiceLevel.medium;
  late List<Topping> _addOns;
  final _notes = TextEditingController();
  int _quantity = 1;

  bool get _isDrink => widget.menuItem.category.isDrink;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..forward();

    final existing = widget.existingCartItem;
    if (existing != null && _isDrink && existing.bobaCustomization != null) {
      final bc = existing.bobaCustomization!;
      _sugar = bc.sugarLevel;
      _ice = bc.iceLevel;
      _cup = bc.cupSize;
      _bobaToppings = bc.toppings.map((t) => t.copyWith(selected: t.selected)).toList();
      _addOns = MenuData.defaultShawarmaAddOns;
      _quantity = existing.quantity;
    } else if (existing != null && !_isDrink && existing.shawarmaCustomization != null) {
      final sc = existing.shawarmaCustomization!;
      _shawarmaSize = sc.size;
      _spice = sc.spiceLevel;
      _addOns = sc.addOns.map((t) => t.copyWith(selected: t.selected)).toList();
      _notes.text = sc.notes;
      _bobaToppings = MenuData.defaultBobaToppings;
      _quantity = existing.quantity;
    } else {
      _bobaToppings = MenuData.defaultBobaToppings;
      _addOns = MenuData.defaultShawarmaAddOns;
    }
  }

  @override
  void dispose() {
    _anim.dispose();
    _notes.dispose();
    super.dispose();
  }

  double get _unitPrice {
    double p = widget.menuItem.basePrice;
    if (_isDrink) {
      p += _cup.priceAddon;
      final selectedToppings = _bobaToppings.where((t) => t.selected).toList();
      if (selectedToppings.isNotEmpty) {
        selectedToppings.sort((a, b) => b.price.compareTo(a.price));
        p += selectedToppings.skip(1).fold(0.0, (s, t) => s + t.price);
      }
    } else {
      p += _shawarmaSize.priceAddon;
      final selectedAddOns = _addOns.where((t) => t.selected).toList();
      if (selectedAddOns.isNotEmpty) {
        selectedAddOns.sort((a, b) => b.price.compareTo(a.price));
        p += selectedAddOns.skip(1).fold(0.0, (s, t) => s + t.price);
      }
    }
    return p;
  }

  double get _totalPrice => _unitPrice * _quantity;

  void _addToCart() {
    final cart = context.read<CartProvider>();
    final existing = widget.existingCartItem;

    final item = CartItem(
      cartItemId: existing?.cartItemId ?? cart.generateCartItemId(),
      menuItem: widget.menuItem,
      bobaCustomization: _isDrink
          ? BobaCustomization(
              sugarLevel: _sugar,
              iceLevel: _ice,
              cupSize: _cup,
              toppings: _bobaToppings
                  .map((t) => t.copyWith(selected: t.selected))
                  .toList(),
            )
          : null,
      shawarmaCustomization: !_isDrink
          ? ShawarmaCustomization(
              size: _shawarmaSize,
              spiceLevel: _spice,
              addOns: _addOns
                  .map((t) => t.copyWith(selected: t.selected))
                  .toList(),
              notes: _notes.text.trim(),
            )
          : null,
      quantity: _quantity,
    );

    if (existing != null) {
      cart.replaceItem(existing.cartItemId, item);
    } else {
      cart.addItem(item);
    }

    final snackText = existing != null
        ? '${widget.menuItem.name} updated'
        : '${widget.menuItem.name} added to cart';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded,
                color: AppColors.success, size: 20),
            const SizedBox(width: 12),
            Text(
              snackText,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        duration: const Duration(seconds: 2),
        margin: const EdgeInsets.fromLTRB(120, 0, 120, 24),
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final fade = CurvedAnimation(parent: _anim, curve: Curves.easeOut);

    return Scaffold(
      backgroundColor: AppColors.ink,
      body: SafeArea(
        child: FadeTransition(
          opacity: fade,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // ── Left: Product image card ──────────
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.35,
                  child: Column(
                    children: [
                      // Image card — fills most height
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Image fills top half
                              Expanded(
                                flex: 5,
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(24),
                                    topRight: Radius.circular(24),
                                  ),
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: Image.asset(
                                      widget.menuItem.imagePath,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => Container(
                                        color: AppColors.surfaceAlt,
                                        child: const Icon(
                                            Icons.fastfood_rounded,
                                            size: 80,
                                            color: AppColors.inkTertiary),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              // Info section below image
                              Expanded(
                                flex: 4,
                                child: Padding(
                                  padding:
                                      const EdgeInsets.fromLTRB(24, 20, 24, 20),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.menuItem.name,
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w800,
                                          color: AppColors.ink,
                                          letterSpacing: -0.3,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 10),
                                      Expanded(
                                        child: Text(
                                          widget.menuItem.description,
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: AppColors.inkSecondary,
                                            height: 1.5,
                                          ),
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      AnimatedSwitcher(
                                        duration:
                                            const Duration(milliseconds: 200),
                                        transitionBuilder: (child, anim) =>
                                            ScaleTransition(
                                                scale: anim, child: child),
                                        child: Text(
                                          'GH₵ ${_totalPrice.toStringAsFixed(2)}',
                                          key: ValueKey(_totalPrice),
                                          style: const TextStyle(
                                            fontSize: 30,
                                            fontWeight: FontWeight.w800,
                                            color: AppColors.brand,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Back button below the card
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.12),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.arrow_back_rounded,
                                  color: Colors.white, size: 18),
                              const SizedBox(width: 8),
                              const Text(
                                'Back to Menu',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 20),

                // ── Right: Options panel (white card) ───────
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Panel header
                        Padding(
                          padding: const EdgeInsets.fromLTRB(28, 24, 28, 4),
                          child: Row(
                            children: [
                              Container(
                                width: 4,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: AppColors.brand,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                'Customize Your Order',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.ink,
                                  letterSpacing: -0.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Options
                        Expanded(
                          child: _isDrink
                              ? _buildBobaOptions()
                              : _buildShawarmaOptions(),
                        ),
                        // Bottom CTA
                        Container(
                          padding: const EdgeInsets.fromLTRB(28, 14, 28, 20),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(24),
                              bottomRight: Radius.circular(24),
                            ),
                            border: Border(
                              top: BorderSide(
                                  color: AppColors.border, width: 1),
                            ),
                          ),
                          child: Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'TOTAL',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.inkTertiary,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  AnimatedSwitcher(
                                    duration:
                                        const Duration(milliseconds: 200),
                                    child: Text(
                                      'GH₵ ${_totalPrice.toStringAsFixed(2)}',
                                      key: ValueKey(_totalPrice),
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.ink,
                                      ),
                                    ),
                                  ),
                                  if (_quantity > 1)
                                    Text(
                                      'GH₵ ${_unitPrice.toStringAsFixed(2)} × $_quantity',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.inkTertiary,
                                      ),
                                    ),
                                ],
                              ),
                              const Spacer(),
                              GestureDetector(
                                onTap: () => Navigator.of(context).pop(),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 24, vertical: 14),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: AppColors.border,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: const Text(
                                    'Cancel',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.inkSecondary,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              // ── Quantity selector ──
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceAlt,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: AppColors.border, width: 1.2),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        if (_quantity > 1) {
                                          setState(() => _quantity--);
                                        }
                                      },
                                      child: Container(
                                        width: 40,
                                        height: 40,
                                        alignment: Alignment.center,
                                        child: Icon(
                                          Icons.remove_rounded,
                                          size: 18,
                                          color: _quantity > 1
                                              ? AppColors.ink
                                              : AppColors.inkTertiary,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: 36,
                                      alignment: Alignment.center,
                                      child: Text(
                                        '$_quantity',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.ink,
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () =>
                                          setState(() => _quantity++),
                                      child: Container(
                                        width: 40,
                                        height: 40,
                                        alignment: Alignment.center,
                                        child: const Icon(
                                          Icons.add_rounded,
                                          size: 18,
                                          color: AppColors.ink,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              GestureDetector(
                                onTap: _addToCart,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 28, vertical: 14),
                                  decoration: BoxDecoration(
                                    color: AppColors.brand,
                                    borderRadius: BorderRadius.circular(14),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.brand
                                            .withValues(alpha: 0.3),
                                        blurRadius: 12,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        widget.isEditing
                                            ? Icons.check_rounded
                                            : Icons.add_shopping_cart_rounded,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        widget.isEditing
                                            ? 'Update Cart'
                                            : 'Add to Cart',
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── BOBA OPTIONS ─────────────────────────────────────
  Widget _buildBobaOptions() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 0, 28, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label('Sugar Level'),
          const SizedBox(height: 10),
          SegmentedSelector<SugarLevel>(
            options: SugarLevel.values,
            selectedOption: _sugar,
            labelBuilder: (l) => l.label,
            onSelected: (l) => setState(() => _sugar = l),
            activeColor: AppColors.brand,
          ),
          const SizedBox(height: 28),
          _label('Ice Level'),
          const SizedBox(height: 10),
          SegmentedSelector<IceLevel>(
            options: IceLevel.values,
            selectedOption: _ice,
            labelBuilder: (l) => l.label,
            onSelected: (l) => setState(() => _ice = l),
            activeColor: AppColors.brand,
          ),
          const SizedBox(height: 28),
          _label('Cup Size'),
          const SizedBox(height: 10),
          _buildCupSizes(),
          const SizedBox(height: 28),
          _label('Toppings'),
          const SizedBox(height: 10),
          _buildToppings(_bobaToppings),
        ],
      ),
    );
  }

  // ── SHAWARMA OPTIONS ─────────────────────────────────
  Widget _buildShawarmaOptions() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 0, 28, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label('Size'),
          const SizedBox(height: 10),
          Row(
            children: ShawarmaSize.values.map((s) {
              final sel = _shawarmaSize == s;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: GestureDetector(
                    onTap: () => setState(() => _shawarmaSize = s),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: sel ? AppColors.brand : AppColors.surfaceAlt,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: sel ? AppColors.brand : AppColors.border,
                          width: 1,
                        ),
                        boxShadow: sel
                            ? [
                                BoxShadow(
                                  color:
                                      AppColors.brand.withValues(alpha: 0.25),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : null,
                      ),
                      child: Center(
                        child: Text(
                          '${s.fullLabel}${s.priceAddon > 0 ? " (+GH₵ ${s.priceAddon.toStringAsFixed(0)})" : ""}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight:
                                sel ? FontWeight.w700 : FontWeight.w400,
                            color: sel
                                ? AppColors.inkOnBrand
                                : AppColors.inkSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 28),
          _label('Spice Level'),
          const SizedBox(height: 10),
          SegmentedSelector<SpiceLevel>(
            options: SpiceLevel.values,
            selectedOption: _spice,
            labelBuilder: (l) {
              final e = switch (l) {
                SpiceLevel.mild => '🟢',
                SpiceLevel.medium => '🟠',
                SpiceLevel.hot => '🔴',
              };
              return '$e ${l.label}';
            },
            onSelected: (l) => setState(() => _spice = l),
            activeColor: switch (_spice) {
              SpiceLevel.mild => AppColors.mildGreen,
              SpiceLevel.medium => AppColors.mediumOrange,
              SpiceLevel.hot => AppColors.hotRed,
            },
          ),
          const SizedBox(height: 28),
          _label('Add-ons'),
          const SizedBox(height: 10),
          _buildToppings(_addOns),
          const SizedBox(height: 28),
          _label('Special Notes'),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: AppColors.surfaceAlt,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border, width: 1),
            ),
            child: TextField(
              controller: _notes,
              maxLength: 120,
              maxLines: 2,
              style: const TextStyle(color: AppColors.ink, fontSize: 14),
              decoration: InputDecoration(
                hintText: 'E.g. no onions, extra sauce…',
                hintStyle: TextStyle(
                    color: AppColors.inkTertiary.withValues(alpha: 0.5)),
                contentPadding: const EdgeInsets.all(16),
                border: InputBorder.none,
                counterStyle: const TextStyle(
                    color: AppColors.inkTertiary, fontSize: 11),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── SHARED WIDGETS ────────────────────────────────────
  Widget _label(String text) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 16,
          decoration: BoxDecoration(
            color: AppColors.brand,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          text.toUpperCase(),
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.inkTertiary,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildCupSizes() {
    return Row(
      children: CupSize.values.map((size) {
        final sel = _cup == size;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: GestureDetector(
              onTap: () => setState(() => _cup = size),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: sel ? AppColors.brand : AppColors.surfaceAlt,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: sel ? AppColors.brand : AppColors.border,
                    width: 1.5,
                  ),
                  boxShadow: sel
                      ? [
                          BoxShadow(
                            color: AppColors.brand.withValues(alpha: 0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : null,
                ),
                child: Column(
                  children: [
                    Text(
                      size.shortLabel,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color:
                            sel ? AppColors.inkOnBrand : AppColors.inkSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      size.fullLabel,
                      style: TextStyle(
                        fontSize: 12,
                        color: sel
                            ? AppColors.inkOnBrand.withValues(alpha: 0.7)
                            : AppColors.inkTertiary,
                      ),
                    ),
                    if (size.priceAddon > 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          '+GH₵ ${size.priceAddon.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: sel
                                ? AppColors.brand
                                : AppColors.inkTertiary,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildToppings(List<Topping> toppings) {
    // Determine which topping gets the free label (most expensive selected)
    final selected = toppings.where((t) => t.selected).toList();
    String? freeId;
    if (selected.isNotEmpty) {
      selected.sort((a, b) => b.price.compareTo(a.price));
      freeId = selected.first.id;
    }

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: toppings.map((t) {
        final isFree = t.selected && t.id == freeId;
        return GestureDetector(
          onTap: () => setState(() => t.selected = !t.selected),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: t.selected
                  ? AppColors.brand.withValues(alpha: 0.08)
                  : AppColors.surfaceAlt,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: t.selected
                    ? AppColors.brand.withValues(alpha: 0.5)
                    : AppColors.border,
                width: 1.2,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: t.selected ? AppColors.brand : Colors.transparent,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: t.selected
                          ? AppColors.brand
                          : AppColors.inkTertiary,
                      width: 1.5,
                    ),
                  ),
                  child: t.selected
                      ? const Icon(Icons.check_rounded,
                          size: 13, color: AppColors.inkOnBrand)
                      : null,
                ),
                const SizedBox(width: 10),
                Text(
                  t.name,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: t.selected ? FontWeight.w600 : FontWeight.w400,
                    color: t.selected ? AppColors.ink : AppColors.inkSecondary,
                  ),
                ),
                const SizedBox(width: 8),
                if (isFree)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'FREE',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: AppColors.success,
                      ),
                    ),
                  )
                else
                  Text(
                    '+GH₵ ${t.price.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color:
                          t.selected ? AppColors.brand : AppColors.inkTertiary,
                    ),
                  ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}


