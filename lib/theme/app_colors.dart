import 'dart:ui';

/// BubbleBliss Design System — Color Tokens
///
/// Clean light palette for a premium in-store kiosk.
class AppColors {
  AppColors._();

  // ── Background & Surfaces ────────────────────────────────
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFAFBFC);
  static const Color surfaceAlt = Color(0xFFF5F6F8);
  static const Color surfaceHover = Color(0xFFF0F1F3);

  // ── Borders ──────────────────────────────────────────────
  static const Color border = Color(0xFFECEDF0);
  static const Color borderStrong = Color(0xFFD8DAE0);

  // ── Brand (pink) ─────────────────────────────────────────
  static const Color brand = Color(0xFFB94888);
  static const Color brandDark = Color(0xFFB57DA0);
  static const Color brandLight = Color(0xFFD9AEC6);
  static const Color brandSurface = Color(0xFFF9F0F5);
  static const Color brandMuted = Color(0xFFE8D0DD);

  // ── Text (Ink) ───────────────────────────────────────────
  static const Color ink = Color(0xFF1C1A1B);
  static const Color inkSecondary = Color(0xFF6B6B76);
  static const Color inkTertiary = Color(0xFF9C9CA8);
  static const Color inkDisabled = Color(0xFFC5C6CD);
  static const Color inkOnBrand = Color(0xFFFFFFFF);

  // ── Feedback ─────────────────────────────────────────────
  static const Color success = Color(0xFF2D9B5A);
  static const Color successSurface = Color(0xFFEBF7F0);
  static const Color error = Color(0xFFD64545);
  static const Color errorSurface = Color(0xFFFDEDED);
  static const Color warning = Color(0xFFE6A23C);

  // ── Spice ────────────────────────────────────────────────
  static const Color mildGreen = Color(0xFF4CAF50);
  static const Color mediumOrange = Color(0xFFFF9800);
  static const Color hotRed = Color(0xFFF44336);

  // ── Payment networks ─────────────────────────────────────
  static const Color mtnYellow = Color(0xFFFFCC00);
  static const Color vodafoneRed = Color(0xFFE60000);
  static const Color airtelBlue = Color(0xFF0066B3);
}
