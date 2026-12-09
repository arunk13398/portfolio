import 'package:flutter/material.dart';

/// Design tokens for colors and gradients aligned with the official flutter.dev palette
/// (Flutter Navy #042B59, Flutter Blue #0553B1, Flutter Sky #027DFD, Flutter Teal #1CDAC5).
abstract final class AppColors {
  static const Color bg = Color(0xFF041428);
  static const Color bgElevated = Color(0xFF042B59);
  static const Color phoneSurface = Color(0xFF061E3D);
  static const Color phoneBezel = Color(0xFF10386B);
  static const Color accent = Color(0xFF027DFD);
  static const Color accentWarm = Color(0xFF1CDAC5);
  static const Color buttonStart = Color(0xFF027DFD);
  static const Color buttonEnd = Color(0xFF0553B1);
  static const Color muted = Color(0xFFA8BDD6);
  static const Color line = Color(0x1FFFFFFF);
  static const Color borderHover = Color(0x66027DFD);
  static const Color cardBg = Color(0x0DFFFFFF);
  static const Color cardBgHover = Color(0x16027DFD);
  static const Color glassFill = Color(0x14FFFFFF);
  static const Color bubbleFill = Color(0x1FFFFFFF);
  static const Color accentSoft = Color(0x24027DFD);
  static const Color navBackdrop = Color(0xCC041428);
  static const Color heroGlow = Color(0xFF053B7A);
  static const Color showcaseGlow = Color(0x4D027DFD);
  static const Color buttonShadow = Color(0x59027DFD);
  static const Color phoneShadow = Color(0x73000000);
  static const Color speechText = Color(0xFF042B59);
  static const Color success = Color(0xFF1CDAC5);

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accentWarm],
  );

  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [buttonStart, buttonEnd],
  );

  static const LinearGradient pillGradient = LinearGradient(
    colors: [buttonStart, buttonEnd],
  );

  static const LinearGradient barGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [accentWarm, accent],
  );

  static const RadialGradient heroRadial = RadialGradient(
    center: Alignment(0.45, 0.1),
    radius: 0.9,
    colors: [heroGlow, bg],
  );

  static const RadialGradient showcaseRadial = RadialGradient(
    colors: [showcaseGlow, bgElevated],
  );
}

/// Layout spacing and responsive breakpoint constants.
abstract final class AppLayout {
  static const double maxContentWidth = 1120;
  static const double navBarHeight = 96;
  static const double desktopBreakpoint = 900;
  static const double tabletBreakpoint = 640;
  static const double sectionVerticalPadding = 64;
  static const double horizontalPadding = 24;

  static bool isWide(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktopBreakpoint;

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tabletBreakpoint;
}

/// Typography tokens and text style helpers.
abstract final class AppTypography {
  static TextStyle gradientDisplay(double size) => TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w800,
        height: 1.05,
        letterSpacing: -1,
        foreground: Paint()
          ..shader = AppColors.accentGradient.createShader(
            const Rect.fromLTWH(0, 0, 420, 80),
          ),
      );

  static TextStyle heroHeadline(bool wide) => TextStyle(
        fontSize: wide ? 60.0 : 38.0,
        fontWeight: FontWeight.w800,
        height: 1.05,
        letterSpacing: -1,
      );

  static TextStyle sectionTitle(bool wide) => TextStyle(
        fontSize: wide ? 42.0 : 30.0,
        fontWeight: FontWeight.w800,
        height: 1.15,
      );

  static const TextStyle sectionTag = TextStyle(
    color: AppColors.accent,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    letterSpacing: 1,
  );

  static const TextStyle eyebrow = TextStyle(
    color: AppColors.accent,
    fontSize: 19,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle lead = TextStyle(
    color: AppColors.muted,
    fontSize: 19,
    height: 1.5,
  );

  static const TextStyle bodyMuted = TextStyle(
    color: AppColors.muted,
    height: 1.55,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle showcaseTitle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w800,
  );

  static const TextStyle navLink = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
  );
}

/// Application Material theme built from design tokens.
abstract final class AppTheme {
  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          secondary: AppColors.accentWarm,
          surface: AppColors.bgElevated,
        ),
        scrollbarTheme: ScrollbarThemeData(
          thumbColor: WidgetStateProperty.all(AppColors.accentSoft),
          radius: const Radius.circular(8),
          thickness: WidgetStateProperty.all(6),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.cardBg,
          hintStyle: const TextStyle(color: AppColors.muted, fontSize: 14),
          labelStyle: const TextStyle(color: AppColors.muted, fontSize: 14),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.line),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.line),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFF87171)),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFF87171), width: 1.5),
          ),
        ),
      );
}
