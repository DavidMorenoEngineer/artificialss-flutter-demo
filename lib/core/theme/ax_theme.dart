import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'ax_colors.dart';

/// Switch for web-font loading. `google_fonts` fetches over the network, so
/// tests turn it off and fall back to the platform font.
abstract final class AxFonts {
  static bool enabled = true;
}

/// Typography follows the site: Space Grotesk (bold) for headlines and small
/// uppercase labels, Inter for body copy. Colours default to the theme's
/// foreground, so the same style works in light and dark mode.
abstract final class AxText {
  static TextStyle display(double size, {Color? color, FontWeight weight = FontWeight.w700}) {
    final base = TextStyle(fontSize: size, height: 1.1, fontWeight: weight, color: color, letterSpacing: -0.02 * size);
    return AxFonts.enabled ? GoogleFonts.spaceGrotesk(textStyle: base) : base;
  }

  static TextStyle body(double size, {Color? color, FontWeight weight = FontWeight.w400}) {
    final base = TextStyle(fontSize: size, height: 1.55, fontWeight: weight, color: color);
    return AxFonts.enabled ? GoogleFonts.inter(textStyle: base) : base;
  }

  static TextStyle label({double size = 11, Color? color}) {
    final base = TextStyle(fontSize: size, height: 1.2, fontWeight: FontWeight.w600, letterSpacing: 1.4, color: color);
    return AxFonts.enabled ? GoogleFonts.spaceGrotesk(textStyle: base) : base;
  }
}

abstract final class AxTheme {
  static ThemeData get light => _build(AxPalette.light);
  static ThemeData get dark => _build(AxPalette.dark);

  static ThemeData _build(AxPalette p) {
    final scheme = ColorScheme(
      brightness: p.brightness,
      primary: p.primary,
      onPrimary: p.onPrimary,
      secondary: p.secondary,
      onSecondary: p.onSecondary,
      tertiary: p.accent,
      onTertiary: p.onAccent,
      error: const Color(0xFFDC2626),
      onError: Colors.white,
      surface: p.card,
      onSurface: p.foreground,
      onSurfaceVariant: p.mutedForeground,
      outline: p.border,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: p.brightness,
      colorScheme: scheme,
      extensions: [p],
      scaffoldBackgroundColor: p.background,
      fontFamily: AxFonts.enabled ? GoogleFonts.inter().fontFamily : null,
      splashFactory: InkSparkle.splashFactory,
      dividerColor: p.border,
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.foreground,
        contentTextStyle: AxText.body(14, color: p.background),
        behavior: SnackBarBehavior.floating,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: p.foreground, borderRadius: BorderRadius.circular(6)),
        textStyle: AxText.body(12, color: p.background),
      ),
    );
  }
}
