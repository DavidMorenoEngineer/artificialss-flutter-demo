import 'package:flutter/material.dart';

/// Design tokens from the artificialss.ai design system (`globals.css`): a warm
/// cream canvas in light mode, a warm near-black one in dark mode, the logo's
/// forest green as primary, a plum secondary and a signal-orange accent.
@immutable
class AxPalette extends ThemeExtension<AxPalette> {
  const AxPalette({
    required this.brightness,
    required this.background,
    required this.foreground,
    required this.card,
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.muted,
    required this.mutedForeground,
    required this.accent,
    required this.onAccent,
    required this.border,
  });

  /// `:root` — hsl values converted from globals.css.
  static const light = AxPalette(
    brightness: Brightness.light,
    background: Color(0xFFF6EFEA), // 26 40% 94%
    foreground: Color(0xFF42352E), // 21 18% 22%
    card: Color(0xFFFFFFFF),
    primary: Color(0xFF357E63), // 158 41% 35%
    onPrimary: Color(0xFFFAFAFA),
    secondary: Color(0xFF82357C), // 305 42% 36%
    onSecondary: Color(0xFFFAFAFA),
    muted: Color(0xFFE9DFD8), // 26 28% 88%
    mutedForeground: Color(0xFF958075), // 21 13% 52%
    accent: Color(0xFFF85E12), // 20 94% 52%
    onAccent: Color(0xFF1A1A1A),
    border: Color(0xFFDBD0C7), // 26 22% 82%
  );

  /// `.dark` — the site's default theme.
  static const dark = AxPalette(
    brightness: Brightness.dark,
    background: Color(0xFF1D1916), // 27 13% 10%
    foreground: Color(0xFFF8FAFC), // 210 40% 98%
    card: Color(0xFF2B2621), // 27 13% 15%
    primary: Color(0xFF44A27F), // 158 41% 45%
    onPrimary: Color(0xFFFAFAFA),
    secondary: Color(0xFF5F3A5C), // 305 24% 30%
    onSecondary: Color(0xFFF8FAFC),
    muted: Color(0xFF3F273D), // 305 24% 20%
    mutedForeground: Color(0xFFA1A1AA), // 240 5% 64.9%
    accent: Color(0xFFF97939), // 20 94% 60%
    onAccent: Color(0xFF1D1916),
    border: Color(0xFF3A322C), // 27 13% 20%
  );

  /// Logo colours — identical in both themes.
  static const logoGreen = Color(0xFF347E67);
  static const logoBrown = Color(0xFF574A40);
  static const logoCream = Color(0xFFFCF7E6);

  final Brightness brightness;
  final Color background;
  final Color foreground;
  final Color card;
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color muted;
  final Color mutedForeground;
  final Color accent;
  final Color onAccent;
  final Color border;

  bool get isDark => brightness == Brightness.dark;

  /// The plum secondary, lifted so it stays readable as text on dark canvases.
  Color get plum => isDark ? const Color(0xFFC88BC2) : secondary;

  /// A soft tint of the primary colour for chips, selected nav pills and tags.
  Color get primarySoft => primary.withValues(alpha: isDark ? 0.18 : 0.12);

  @override
  AxPalette copyWith({Color? primary, Color? accent}) => AxPalette(
    brightness: brightness,
    background: background,
    foreground: foreground,
    card: card,
    primary: primary ?? this.primary,
    onPrimary: onPrimary,
    secondary: secondary,
    onSecondary: onSecondary,
    muted: muted,
    mutedForeground: mutedForeground,
    accent: accent ?? this.accent,
    onAccent: onAccent,
    border: border,
  );

  @override
  AxPalette lerp(AxPalette? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AxPalette(
      brightness: t < 0.5 ? brightness : other.brightness,
      background: l(background, other.background),
      foreground: l(foreground, other.foreground),
      card: l(card, other.card),
      primary: l(primary, other.primary),
      onPrimary: l(onPrimary, other.onPrimary),
      secondary: l(secondary, other.secondary),
      onSecondary: l(onSecondary, other.onSecondary),
      muted: l(muted, other.muted),
      mutedForeground: l(mutedForeground, other.mutedForeground),
      accent: l(accent, other.accent),
      onAccent: l(onAccent, other.onAccent),
      border: l(border, other.border),
    );
  }
}

extension AxPaletteContext on BuildContext {
  /// The active brand palette (light or dark).
  AxPalette get ax => Theme.of(this).extension<AxPalette>() ?? AxPalette.dark;
}
