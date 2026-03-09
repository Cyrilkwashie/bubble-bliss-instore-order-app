"""
Generate unique product images for BubbleBliss menu items.
Each image has a gradient + decorative elements matching the product's color.
"""

import os, math, random, hashlib
from PIL import Image, ImageDraw, ImageFont, ImageFilter

OUT = "assets/images/menu"
W, H = 800, 800

ITEMS = [
    # (filename, display_name, hex_color, category_emoji)
    # ── MILK TEA ──
    ("brown_sugar_milk", "Brown Sugar\nMilk", 0x8D6E63, "🧋"),
    ("dalgona_coffee", "Dalgona\nCoffee", 0xD4A574, "☕"),
    ("caramel_dream", "Caramel\nDream", 0xD4A574, "🍮"),
    ("coconut_milk", "Coconut\nMilk", 0xA8D5BA, "🥥"),
    ("vanilla_bliss", "Vanilla\nBliss", 0xFFF8E1, "🍦"),
    ("blueberry_bluey", "Blueberry\nBluey", 0x7986CB, "🫐"),
    ("original_classic", "Original\nClassic", 0xD4A574, "🍵"),
    ("lilac_grape", "Lilac\nGrape", 0x9B7BB8, "🍇"),
    ("honeydew_melon", "Dew Drop\nHoneydew", 0xA5D6A7, "🍈"),
    ("blue_lava", "Blue\nLava", 0x42A5F5, "🌊"),
    ("terrific_taro", "Terrific\nTaro", 0x9B7BB8, "🟣"),
    ("strawberry_rosey", "Strawberry\nRosey Rush", 0xEF5350, "🍓"),
    ("banana_breeze", "Banana\nBreeze", 0xFFE082, "🍌"),
    ("matcha_emerald", "Matcha\nEmerald", 0x7CB342, "🍵"),
    ("chocolate_delight", "Chocolate\nDelight", 0x6D4C41, "🍫"),
    ("mango_magic", "Mango\nMagic", 0xFFB74D, "🥭"),
    ("pinata_pineapple", "Pinata\nPineapple", 0xFFD54F, "🍍"),
    ("chai_chiller", "Chai\nChiller", 0xFF8A65, "🫖"),
    ("frosted_chocolate", "Frosted\nChocolate", 0x5D4037, "🍫"),
    ("zesty_pineapple_ginger", "Zesty Pineapple\nGinger", 0xFFD54F, "🍍"),
    ("purple_cloud_ube", "Purple Cloud\nUbe", 0x9C27B0, "💜"),
    ("lotus", "Lotus\nPremium", 0xBF8040, "🪷"),
    ("oreo", "Oreo\nPremium", 0x424242, "🍪"),
    ("tiramisu", "Tiramisu\nPremium", 0xA1887F, "🍰"),
    # ── ICED TEA ──
    ("fizzy_lemonade", "Fizzy\nLemonade", 0xFFF176, "🍋"),
    ("peach_perfect", "Peach Perfect\nPeach", 0xFFCC80, "🍑"),
    ("spiced_chai", "Spiced\nChai", 0xFF8A65, "🫖"),
    # ── HQ SPECIAL ──
    ("corny_boba_popcorn", "Corny Boba\nPopcorn", 0xFFE082, "🍿"),
    ("cheesy_mango", "Cheesy\nMango", 0xFFB74D, "🧀"),
    ("c3_blaze", "C3\nBlaze", 0x6D4C41, "🔥"),
    ("pina_colada", "Piña\nColada", 0xFFF8E1, "🏝️"),
    ("cheesy_ube", "Cheesy\nUbe", 0x9C27B0, "🧀"),
    # ── MILKSHAKES ──
    ("creamy_chai_shake", "Creamy Chai\nShake", 0xFF8A65, "🥤"),
    ("bubble_gum_shake", "Bubble Gum\nShake", 0xF48FB1, "🫧"),
    ("vanilla_shake", "Vanilla\nShake", 0xFFF8E1, "🥤"),
    # ── SHAWARMA ──
    ("chicken_shawarma", "Chicken\nShawarma", 0xFFCC80, "🐔"),
    ("beef_shawarma", "Beef\nShawarma", 0xBCAAA4, "🥩"),
    ("mixed_shawarma", "Mixed\nShawarma", 0xFFAB91, "🌯"),
]


def hex_to_rgb(h):
    return ((h >> 16) & 0xFF, (h >> 8) & 0xFF, h & 0xFF)


def darken(rgb, factor=0.55):
    return tuple(int(c * factor) for c in rgb)


def lighten(rgb, factor=0.35):
    return tuple(min(255, int(c + (255 - c) * factor)) for c in rgb)


def mix(c1, c2, t):
    return tuple(int(a + (b - a) * t) for a, b in zip(c1, c2))


def seeded_random(seed_str):
    """Deterministic random from a string seed."""
    h = int(hashlib.md5(seed_str.encode()).hexdigest(), 16)
    return random.Random(h)


def draw_gradient(draw, w, h, top_color, bot_color):
    for y in range(h):
        t = y / h
        c = mix(top_color, bot_color, t)
        draw.line([(0, y), (w, y)], fill=c)


def draw_bubbles(draw, w, h, base_rgb, rng, count=12):
    """Draw translucent circular bokeh bubbles."""
    for _ in range(count):
        r = rng.randint(20, 90)
        x = rng.randint(-r, w + r)
        y = rng.randint(-r, h + r)
        alpha = rng.randint(18, 55)
        col = lighten(base_rgb, rng.uniform(0.15, 0.5))
        draw.ellipse([x - r, y - r, x + r, y + r],
                     fill=(*col, alpha))


def draw_wave(draw, w, h, base_rgb, rng, y_offset=0.65):
    """Draw a soft wave/splash shape in the lower part."""
    points = []
    base_y = int(h * y_offset)
    amp = rng.randint(30, 70)
    freq = rng.uniform(0.008, 0.015)
    phase = rng.uniform(0, math.pi * 2)
    for x in range(0, w + 1, 4):
        y = base_y + int(amp * math.sin(freq * x + phase))
        points.append((x, y))
    points.append((w, h))
    points.append((0, h))
    col = darken(base_rgb, 0.7)
    draw.polygon(points, fill=(*col, 60))


def draw_emoji_text(img, emoji, rng):
    """Draw a large centered emoji-like decorative circle with text."""
    draw = ImageDraw.Draw(img, "RGBA")
    cx, cy = W // 2, H // 2 - 30
    r = 140
    # Soft glow circle
    for i in range(5):
        ri = r + (5 - i) * 12
        alpha = 8 + i * 4
        draw.ellipse([cx - ri, cy - ri, cx + ri, cy + ri],
                     fill=(255, 255, 255, alpha))
    # Inner bright circle
    draw.ellipse([cx - r, cy - r, cx + r, cy + r],
                 fill=(255, 255, 255, 50))


def generate_image(filename, display_name, hex_color, emoji):
    rng = seeded_random(filename)
    base = hex_to_rgb(hex_color)
    top = lighten(base, 0.25)
    bot = darken(base, 0.65)

    img = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    draw = ImageDraw.Draw(img, "RGBA")

    # 1. Gradient background
    draw_gradient(draw, W, H, top, bot)

    # 2. Wave shape
    draw_wave(draw, W, H, base, rng, rng.uniform(0.55, 0.72))
    draw_wave(draw, W, H, lighten(base, 0.2), rng, rng.uniform(0.65, 0.82))

    # 3. Bokeh bubbles
    draw_bubbles(draw, W, H, base, rng, rng.randint(10, 18))

    # 4. Central glow
    draw_emoji_text(img, emoji, rng)

    # 5. Small decorative dots in a pattern
    for _ in range(rng.randint(5, 12)):
        r = rng.randint(4, 14)
        x = rng.randint(r, W - r)
        y = rng.randint(r, H - r)
        alpha = rng.randint(30, 80)
        draw.ellipse([x - r, y - r, x + r, y + r],
                     fill=(255, 255, 255, alpha))

    # 6. Product name text
    try:
        font_large = ImageFont.truetype("assets/fonts/Poppins-Bold.ttf", 60)
        font_small = ImageFont.truetype("assets/fonts/Poppins-SemiBold.ttf", 28)
    except OSError:
        font_large = ImageFont.load_default()
        font_small = font_large

    # Text shadow + text
    lines = display_name.split("\n")
    total_h = len(lines) * 68
    start_y = (H - total_h) // 2 - 10
    for i, line in enumerate(lines):
        bbox = draw.textbbox((0, 0), line, font=font_large)
        tw = bbox[2] - bbox[0]
        tx = (W - tw) // 2
        ty = start_y + i * 68
        # Shadow
        draw.text((tx + 2, ty + 3), line, fill=(0, 0, 0, 90), font=font_large)
        # Main
        draw.text((tx, ty), line, fill=(255, 255, 255, 240), font=font_large)

    # Emoji below name
    emoji_y = start_y + len(lines) * 68 + 10
    bbox = draw.textbbox((0, 0), emoji, font=font_small)
    ew = bbox[2] - bbox[0]
    draw.text(((W - ew) // 2, emoji_y), emoji, fill=(255, 255, 255, 200),
              font=font_small)

    # 7. Slight blur for a dreamy look, then sharpen center
    img_rgb = img.convert("RGB")

    path = os.path.join(OUT, f"{filename}.png")
    img_rgb.save(path, "PNG", quality=95)
    print(f"  ✓ {path}")


def main():
    os.makedirs(OUT, exist_ok=True)
    print(f"Generating {len(ITEMS)} product images...\n")
    for fname, name, color, emoji in ITEMS:
        generate_image(fname, name, color, emoji)
    print(f"\nDone! {len(ITEMS)} images saved to {OUT}/")


if __name__ == "__main__":
    main()
