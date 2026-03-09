import '../models/models.dart';

class MenuData {
  MenuData._();

  // ═══════════════════════════════════════════════════════
  //  MILK TEA  — base = GHS 35 (Small), Large +5
  //  Premium (Lotus / Oreo / Tiramisu) = GHS 50
  // ═══════════════════════════════════════════════════════
  static const List<MenuItem> milkTeaItems = [
    MenuItem(id: 'mt_01', name: 'Brown Sugar Milk', description: 'Rich brown sugar swirled with creamy milk and chewy boba pearls', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFF8D6E63),
    MenuItem(id: 'mt_02', name: 'Dalgona Coffee', description: 'Whipped coffee over fresh milk with tapioca pearls', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFD4A574),
    MenuItem(id: 'mt_03', name: 'Caramel Dream Milk', description: 'Smooth caramel blended with creamy milk tea base', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFD4A574),
    MenuItem(id: 'mt_04', name: 'Coconut Milk', description: 'Refreshing coconut milk tea with a tropical twist', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFF5F5F0),
    MenuItem(id: 'mt_05', name: 'Vanilla Bliss', description: 'Classic vanilla infused milk tea, smooth and creamy', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFFFF8E1),
    MenuItem(id: 'mt_06', name: 'Blueberry-Bluey', description: 'Sweet blueberry flavour with creamy milk and boba', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFF7986CB),
    MenuItem(id: 'mt_07', name: 'Original (Classic Tea)', description: 'The timeless classic black milk tea with pearls', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFD4A574),
    MenuItem(id: 'mt_08', name: 'Lilac (Grape)', description: 'Fragrant grape-flavoured milk tea in a lovely lilac hue', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFF9B7BB8),
    MenuItem(id: 'mt_09', name: 'Dew Drop-Honeydew', description: 'Refreshing honeydew melon with creamy milk tea', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFA5D6A7),
    MenuItem(id: 'mt_10', name: 'Blue Lava', description: 'Vibrant blue tea with a burst of tropical flavour', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFF42A5F5),
    MenuItem(id: 'mt_11', name: 'Terrific Taro', description: 'Smooth taro root blended with fresh milk and boba pearls', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFF9B7BB8),
    MenuItem(id: 'mt_12', name: 'Strawberry-Rosey Rush', description: 'Sweet strawberry with a rosey floral twist over milk', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFEF5350),
    MenuItem(id: 'mt_13', name: 'Banana Breeze', description: 'Creamy banana milk tea with a smooth finish', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFFFE082),
    MenuItem(id: 'mt_14', name: 'Matcha-Emerald', description: 'Premium Japanese matcha with frothy milk and pearls', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFF7CB342),
    MenuItem(id: 'mt_15', name: 'Chocolate Delight', description: 'Rich chocolate blended with smooth milk tea', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFF6D4C41),
    MenuItem(id: 'mt_16', name: 'Mango Magic', description: 'Fresh mango swirled with creamy milk and boba', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFFFB74D),
    MenuItem(id: 'mt_17', name: 'Pinata-Pineapple', description: 'Tropical pineapple burst with creamy milk tea', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFFFD54F),
    MenuItem(id: 'mt_18', name: 'Chai Chiller', description: 'Spiced chai blended with cold milk and tapioca', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFFF8A65),
    MenuItem(id: 'mt_19', name: 'Frosted Chocolate', description: 'Icy frosted chocolate milk tea with a creamy swirl', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFF5D4037),
    MenuItem(id: 'mt_20', name: 'Zesty-Pineapple Ginger', description: 'Pineapple with a kick of ginger in smooth milk tea', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFFFD54F),
    MenuItem(id: 'mt_21', name: 'Purple Cloud - Ube', description: 'Dreamy ube (purple yam) milk tea with a velvety finish', basePrice: 35.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFF9C27B0),
    MenuItem(id: 'mt_22', name: 'Lotus', description: 'Premium Biscoff lotus flavour in creamy milk tea', basePrice: 50.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFBF8040),
    MenuItem(id: 'mt_23', name: 'Oreo', description: 'Crushed Oreo cookies blended into creamy milk tea', basePrice: 50.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFF424242),
    MenuItem(id: 'mt_24', name: 'Tiramisu', description: 'Italian tiramisu-inspired milk tea, rich and indulgent', basePrice: 50.0, category: MenuCategory.milkTea, imagePath: 'assets/images/menu/milk_tea.png', colorValue: 0xFFA1887F),
  ];

  // ═══════════════════════════════════════════════════════
  //  ICED TEA  — base = GHS 35 (Small), Large +5
  // ═══════════════════════════════════════════════════════
  static const List<MenuItem> icedTeaItems = [
    MenuItem(id: 'it_01', name: 'Fizzy Lemonade', description: 'Sparkling lemonade iced tea, tangy and refreshing', basePrice: 35.0, category: MenuCategory.icedTea, imagePath: 'assets/images/menu/iced_tea.png', colorValue: 0xFFFFF176),
    MenuItem(id: 'it_02', name: 'Peach Perfect Peach', description: 'Sweet peach iced tea with a fruity aroma', basePrice: 35.0, category: MenuCategory.icedTea, imagePath: 'assets/images/menu/iced_tea.png', colorValue: 0xFFFFCC80),
    MenuItem(id: 'it_03', name: 'Spiced Chai', description: 'Warm spiced chai served over ice, bold and fragrant', basePrice: 35.0, category: MenuCategory.icedTea, imagePath: 'assets/images/menu/iced_tea.png', colorValue: 0xFFFF8A65),
  ];

  // ═══════════════════════════════════════════════════════
  //  HQ SPECIAL  — base = GHS 45 (Small), Large +5
  // ═══════════════════════════════════════════════════════
  static const List<MenuItem> hqSpecialItems = [
    MenuItem(id: 'hq_01', name: 'Corny Boba-Popcorn', description: 'A fun popcorn-infused boba drink, sweet and crunchy', basePrice: 45.0, category: MenuCategory.hqSpecial, imagePath: 'assets/images/menu/hq_special.png', colorValue: 0xFFFFE082),
    MenuItem(id: 'hq_02', name: 'Cheesy Mango', description: 'Creamy cheese foam over fresh mango tea', basePrice: 45.0, category: MenuCategory.hqSpecial, imagePath: 'assets/images/menu/hq_special.png', colorValue: 0xFFFFB74D),
    MenuItem(id: 'hq_03', name: 'C3 Blaze', description: 'Chocolate chip cookie flavour — rich, bold and delicious', basePrice: 45.0, category: MenuCategory.hqSpecial, imagePath: 'assets/images/menu/hq_special.png', colorValue: 0xFF6D4C41),
    MenuItem(id: 'hq_04', name: 'Pina Colada', description: 'Pineapple & coconut tropical boba blend', basePrice: 45.0, category: MenuCategory.hqSpecial, imagePath: 'assets/images/menu/hq_special.png', colorValue: 0xFFFFF8E1),
    MenuItem(id: 'hq_05', name: 'Cheesy Ube', description: 'Purple ube with a layer of rich cheese foam', basePrice: 45.0, category: MenuCategory.hqSpecial, imagePath: 'assets/images/menu/hq_special.png', colorValue: 0xFF9C27B0),
  ];

  // ═══════════════════════════════════════════════════════
  //  MILKSHAKES  — GHS 55 flat (no cup size choice)
  // ═══════════════════════════════════════════════════════
  static const List<MenuItem> milkshakeItems = [
    MenuItem(id: 'ms_01', name: 'Creamy Chai', description: 'Thick creamy chai milkshake topped with whipped cream', basePrice: 55.0, category: MenuCategory.milkshake, imagePath: 'assets/images/menu/milkshake.png', colorValue: 0xFFFF8A65),
    MenuItem(id: 'ms_02', name: 'Bubble Gum', description: 'Fun bubblegum-flavoured milkshake, sweet and playful', basePrice: 55.0, category: MenuCategory.milkshake, imagePath: 'assets/images/menu/milkshake.png', colorValue: 0xFFF48FB1),
    MenuItem(id: 'ms_03', name: 'Vanilla', description: 'Classic vanilla bean milkshake, rich and smooth', basePrice: 55.0, category: MenuCategory.milkshake, imagePath: 'assets/images/menu/milkshake.png', colorValue: 0xFFFFF8E1),
  ];

  // ═══════════════════════════════════════════════════════
  //  SHAWARMA  — prices vary by protein & size
  //  Chicken: S=40, L=50 | Beef: S=45, L=55 | Mixed: 65
  // ═══════════════════════════════════════════════════════
  static const List<MenuItem> shawarmaItems = [
    MenuItem(id: 'sha_01', name: 'Chicken Shawarma', description: 'Tender marinated chicken with garlic sauce in warm pita', basePrice: 40.0, category: MenuCategory.shawarma, imagePath: 'assets/images/menu/shawarma.png', colorValue: 0xFFFFCC80),
    MenuItem(id: 'sha_02', name: 'Beef Shawarma', description: 'Slow-roasted seasoned beef with tahini and fresh veggies', basePrice: 45.0, category: MenuCategory.shawarma, imagePath: 'assets/images/menu/shawarma.png', colorValue: 0xFFBCAAA4),
    MenuItem(id: 'sha_03', name: 'Mixed Shawarma', description: 'Generous portions of chicken and beef with all toppings', basePrice: 65.0, category: MenuCategory.shawarma, imagePath: 'assets/images/menu/shawarma.png', colorValue: 0xFFFFAB91),
  ];

  /// All drink items across all drink categories.
  static List<MenuItem> get allDrinkItems => [
    ...milkTeaItems,
    ...icedTeaItems,
    ...hqSpecialItems,
    ...milkshakeItems,
  ];

  /// Items for a given category.
  static List<MenuItem> itemsForCategory(MenuCategory cat) {
    switch (cat) {
      case MenuCategory.milkTea:
        return milkTeaItems;
      case MenuCategory.icedTea:
        return icedTeaItems;
      case MenuCategory.hqSpecial:
        return hqSpecialItems;
      case MenuCategory.milkshake:
        return milkshakeItems;
      case MenuCategory.shawarma:
        return shawarmaItems;
    }
  }

  // ═══════════════════════════════════════════════════════
  //  TOPPINGS (for drinks)  — first one FREE
  // ═══════════════════════════════════════════════════════
  static List<Topping> get defaultBobaToppings => [
    Topping(id: 'top_01', name: 'Chocolate', price: 3.00),
    Topping(id: 'top_02', name: 'Sweetened Choco', price: 3.00),
    Topping(id: 'top_03', name: 'Vanilla', price: 3.00),
    Topping(id: 'top_04', name: 'Cheese Foam', price: 5.00),
    Topping(id: 'top_05', name: 'Strawberry Popping', price: 3.50),
    Topping(id: 'top_06', name: 'Blueberry Popping', price: 3.50),
    Topping(id: 'top_07', name: 'Mint Popping', price: 3.50),
    Topping(id: 'top_08', name: 'Whipped Cream', price: 4.00),
    Topping(id: 'top_09', name: 'Biscoff Spread', price: 5.00),
    Topping(id: 'top_10', name: 'Caramel Syrup', price: 3.00),
    Topping(id: 'top_11', name: 'Grape Popping', price: 3.50),
    Topping(id: 'top_12', name: 'Strawberry Jam', price: 3.00),
  ];

  // ═══════════════════════════════════════════════════════
  //  ADD-ONS (for shawarma)  — first one FREE
  // ═══════════════════════════════════════════════════════
  static List<Topping> get defaultShawarmaAddOns => [
    Topping(id: 'addon_01', name: 'Extra Meat', price: 8.00),
    Topping(id: 'addon_02', name: 'Cheese', price: 4.00),
    Topping(id: 'addon_03', name: 'Fries', price: 6.00),
    Topping(id: 'addon_04', name: 'Garlic Sauce', price: 2.00),
    Topping(id: 'addon_05', name: 'Hot Sauce', price: 2.00),
    Topping(id: 'addon_06', name: 'Hummus', price: 4.00),
  ];
}
