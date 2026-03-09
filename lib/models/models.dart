enum MenuCategory {
  milkTea,
  icedTea,
  hqSpecial,
  milkshake,
  shawarma;

  /// Whether this category is a drink (uses boba customization).
  bool get isDrink => this != shawarma;

  String get label {
    switch (this) {
      case milkTea:
        return 'Milk Tea';
      case icedTea:
        return 'Iced Tea';
      case hqSpecial:
        return 'HQ Special';
      case milkshake:
        return 'Milkshakes';
      case shawarma:
        return 'Shawarma';
    }
  }
}

enum SugarLevel {
  zero('0%'),
  twentyFive('25%'),
  fifty('50%'),
  seventyFive('75%'),
  hundred('100%');

  final String label;
  const SugarLevel(this.label);
}

enum IceLevel {
  noIce('No Ice'),
  lessIce('Less Ice'),
  regular('Regular'),
  extraIce('Extra Ice');

  final String label;
  const IceLevel(this.label);
}

enum CupSize {
  small('S', 'Small (500ml)', 0.0),
  large('L', 'Large (700ml)', 5.0);

  final String shortLabel;
  final String fullLabel;
  final double priceAddon;
  const CupSize(this.shortLabel, this.fullLabel, this.priceAddon);
}

enum ShawarmaSize {
  small('S', 'Small', 0.0),
  large('L', 'Large', 10.0);

  final String shortLabel;
  final String fullLabel;
  final double priceAddon;
  const ShawarmaSize(this.shortLabel, this.fullLabel, this.priceAddon);
}

enum SpiceLevel {
  mild('Mild'),
  medium('Medium'),
  hot('Hot');

  final String label;
  const SpiceLevel(this.label);
}

class Topping {
  final String id;
  final String name;
  final double price;
  bool selected;

  Topping({
    required this.id,
    required this.name,
    required this.price,
    this.selected = false,
  });

  Topping copyWith({bool? selected}) {
    return Topping(
      id: id,
      name: name,
      price: price,
      selected: selected ?? this.selected,
    );
  }
}

class MenuItem {
  final String id;
  final String name;
  final String description;
  final double basePrice;
  final MenuCategory category;
  final String imagePath;
  final int colorValue;

  const MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.basePrice,
    required this.category,
    required this.imagePath,
    required this.colorValue,
  });
}

class BobaCustomization {
  SugarLevel sugarLevel;
  IceLevel iceLevel;
  CupSize cupSize;
  List<Topping> toppings;

  BobaCustomization({
    this.sugarLevel = SugarLevel.fifty,
    this.iceLevel = IceLevel.regular,
    this.cupSize = CupSize.small,
    List<Topping>? toppings,
  }) : toppings = toppings ?? [];

  double get toppingsTotal {
    final selected = toppings.where((t) => t.selected).toList();
    if (selected.isEmpty) return 0.0;
    // First topping is free — skip the most expensive one
    selected.sort((a, b) => b.price.compareTo(a.price));
    return selected.skip(1).fold(0.0, (sum, t) => sum + t.price);
  }

  double get sizeAddon => cupSize.priceAddon;

  String get summary {
    final parts = <String>[];
    parts.add('Sugar: ${sugarLevel.label}');
    parts.add('Ice: ${iceLevel.label}');
    parts.add('Size: ${cupSize.fullLabel}');
    final selectedToppings = toppings.where((t) => t.selected).toList();
    if (selectedToppings.isNotEmpty) {
      parts.add('Toppings: ${selectedToppings.map((t) => t.name).join(', ')}');
    }
    return parts.join(' · ');
  }

  BobaCustomization copy() {
    return BobaCustomization(
      sugarLevel: sugarLevel,
      iceLevel: iceLevel,
      cupSize: cupSize,
      toppings: toppings.map((t) => t.copyWith(selected: t.selected)).toList(),
    );
  }
}

class ShawarmaCustomization {
  ShawarmaSize size;
  SpiceLevel spiceLevel;
  List<Topping> addOns;
  String notes;

  ShawarmaCustomization({
    this.size = ShawarmaSize.small,
    this.spiceLevel = SpiceLevel.medium,
    List<Topping>? addOns,
    this.notes = '',
  }) : addOns = addOns ?? [];

  double get sizeAddon => size.priceAddon;

  double get addOnsTotal {
    final selected = addOns.where((t) => t.selected).toList();
    if (selected.isEmpty) return 0.0;
    // First add-on is free — skip the most expensive one
    selected.sort((a, b) => b.price.compareTo(a.price));
    return selected.skip(1).fold(0.0, (sum, t) => sum + t.price);
  }

  String get summary {
    final parts = <String>[];
    parts.add('Size: ${size.fullLabel}');
    parts.add('Spice: ${spiceLevel.label}');
    final selectedAddOns = addOns.where((t) => t.selected).toList();
    if (selectedAddOns.isNotEmpty) {
      parts.add('Add-ons: ${selectedAddOns.map((t) => t.name).join(', ')}');
    }
    if (notes.isNotEmpty) {
      parts.add('Notes: $notes');
    }
    return parts.join(' · ');
  }

  ShawarmaCustomization copy() {
    return ShawarmaCustomization(
      size: size,
      spiceLevel: spiceLevel,
      addOns: addOns.map((t) => t.copyWith(selected: t.selected)).toList(),
      notes: notes,
    );
  }
}

class CartItem {
  final String cartItemId;
  final MenuItem menuItem;
  final BobaCustomization? bobaCustomization;
  final ShawarmaCustomization? shawarmaCustomization;
  int quantity;

  CartItem({
    required this.cartItemId,
    required this.menuItem,
    this.bobaCustomization,
    this.shawarmaCustomization,
    this.quantity = 1,
  });

  double get unitPrice {
    double price = menuItem.basePrice;
    if (bobaCustomization != null) {
      price += bobaCustomization!.toppingsTotal + bobaCustomization!.sizeAddon;
    }
    if (shawarmaCustomization != null) {
      price += shawarmaCustomization!.addOnsTotal + shawarmaCustomization!.sizeAddon;
    }
    return price;
  }

  double get totalPrice => unitPrice * quantity;

  String get customizationSummary {
    if (bobaCustomization != null) return bobaCustomization!.summary;
    if (shawarmaCustomization != null) return shawarmaCustomization!.summary;
    return '';
  }
}

enum PaymentNetwork { mtnMomo, vodafoneCash, airtelTigo }

enum OrderStatus { pending, processing, paid, failed }

class Order {
  final String orderId;
  final String orderNumber;
  final List<CartItem> items;
  final double subtotal;
  final double tax;
  final double total;
  final PaymentNetwork paymentNetwork;
  final OrderStatus status;
  final DateTime createdAt;

  const Order({
    required this.orderId,
    required this.orderNumber,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.total,
    required this.paymentNetwork,
    required this.status,
    required this.createdAt,
  });
}
