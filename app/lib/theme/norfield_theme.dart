// Purpose: Colours and text styles for the Norfield screens.
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class C {
  static const primary = Color(0xFF3B6D11);
  static const primaryContainer = Color(0xFFEAF3DE);
  static const onPrimaryContainer = Color(0xFF27500A);
  static const secondary = Color(0xFF0F6E56);
  static const secondaryContainer = Color(0xFFE1F5EE);
  static const onSecondaryContainer = Color(0xFF085041);
  static const tertiary = Color(0xFF854F0B);
  static const tertiaryContainer = Color(0xFFFAEEDA);
  static const amberLight = Color(0xFFFAC775);
  static const buyer = Color(0xFF185FA5);
  static const buyerContainer = Color(0xFFE6F1FB);
  static const error = Color(0xFFA32D2D);
  static const errorContainer = Color(0xFFFCEBEB);
  static const surface = Color(0xFFFFFFFF);
  static const onSurface = Color(0xFF1A1A18);
  static const background = Color(0xFFF1EFE8);
  static const container = Color(0xFFE8E5DC);
  static const muted = Color(0xFF5F5E5A);
  static const bodyDark = Color(0xFF444441);
  static const outline = Color(0xFFD3D1C7);
}

/// Text styles matching the Tailwind tokens.
class T {
  static TextStyle _head(double s, double h, Color c) => GoogleFonts.faustina(
      fontSize: s, height: h / s, fontWeight: FontWeight.w500, color: c);
  static TextStyle _sans(double s, double h, Color c, FontWeight w) =>
      GoogleFonts.instrumentSans(
          fontSize: s, height: h / s, fontWeight: w, color: c);

  static TextStyle headlineLg([Color c = C.onSurface]) => _head(24, 30, c);
  static TextStyle headlineMd([Color c = C.onSurface]) => _head(20, 26, c);
  static TextStyle headlineSm([Color c = C.onSurface]) => _head(17, 23, c);
  static TextStyle metric([Color c = C.onSurface]) => _head(26, 32, c);
  static TextStyle bodyLg([Color c = C.onSurface]) =>
      _sans(16, 24, c, FontWeight.w400);
  static TextStyle body([Color c = C.muted]) =>
      _sans(14, 20, c, FontWeight.w400);
  static TextStyle labelLg([Color c = C.onSurface]) =>
      _sans(16, 20, c, FontWeight.w500);
  static TextStyle label([Color c = C.onSurface]) =>
      _sans(14, 18, c, FontWeight.w500);
  static TextStyle small([Color c = C.muted]) =>
      _sans(12, 16, c, FontWeight.w400);
  static TextStyle mono([Color c = C.muted]) =>
      GoogleFonts.redHatMono(fontSize: 12, height: 16 / 12, color: c);
}

ThemeData buildTheme() {
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));
  OutlineInputBorder border(Color c) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: c),
      );

  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: C.primary,
      primary: C.primary,
      surface: C.surface,
      error: C.error,
    ),
    scaffoldBackgroundColor: C.background,
    textTheme: GoogleFonts.instrumentSansTextTheme(),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        shape: shape,
        textStyle: GoogleFonts.instrumentSans(
            fontSize: 14, fontWeight: FontWeight.w500),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        backgroundColor: C.surface,
        foregroundColor: C.onSurface,
        side: const BorderSide(color: C.outline),
        shape: shape,
        textStyle: GoogleFonts.instrumentSans(
            fontSize: 14, fontWeight: FontWeight.w500),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: C.surface,
      isDense: true,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      enabledBorder: border(C.outline),
      focusedBorder: border(C.primary),
      border: border(C.outline),
    ),
  );
}
