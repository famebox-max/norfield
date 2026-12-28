// Purpose: The one theme: shared colours, text styles and controls.
import 'package:material_ui/material_ui.dart';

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

// Older names, still used by some screens.
const kPrimary = C.primary;
const kPrimaryLight = C.primaryContainer;
const kBackground = C.background;
const kOutline = C.outline;
const kText = C.onSurface;
const kMuted = C.muted;
const kBlue = C.buyer;
const kBlueLight = C.buyerContainer;
const kTeal = C.secondary;
const kTealLight = C.secondaryContainer;

const kHeading = TextStyle(fontFamily: 'Faustina', fontSize: 22, fontWeight: FontWeight.w500, color: kText);
const kSmall = TextStyle(fontSize: 13, color: kMuted, height: 1.4);

/// Text styles matching the Tailwind tokens.
class T {
  static TextStyle _head(double s, double h, Color c) =>
      TextStyle(fontSize: s, height: h / s, fontWeight: FontWeight.w500, color: c);
  static TextStyle _sans(double s, double h, Color c, FontWeight w) =>
      TextStyle(fontSize: s, height: h / s, fontWeight: w, color: c);

  static TextStyle headlineLg([Color c = C.onSurface]) => _head(24, 30, c);
  static TextStyle headlineMd([Color c = C.onSurface]) => _head(20, 26, c);
  static TextStyle headlineSm([Color c = C.onSurface]) => _head(17, 23, c);
  static TextStyle metric([Color c = C.onSurface]) => _head(26, 32, c);
  static TextStyle bodyLg([Color c = C.onSurface]) => _sans(16, 24, c, FontWeight.w400);
  static TextStyle body([Color c = C.muted]) => _sans(14, 20, c, FontWeight.w400);
  static TextStyle labelLg([Color c = C.onSurface]) => _sans(16, 20, c, FontWeight.w500);
  static TextStyle label([Color c = C.onSurface]) => _sans(14, 18, c, FontWeight.w500);
  static TextStyle small([Color c = C.muted]) => _sans(12, 16, c, FontWeight.w400);
  static TextStyle mono([Color c = C.muted]) =>
      TextStyle(fontFamily: 'monospace', fontSize: 12, height: 16 / 12, color: c);
}

final _shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));
OutlineInputBorder _border(Color c) =>
    OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: BorderSide(color: c));
const _buttonText = TextStyle(fontFamily: 'InstrumentSans', fontSize: 14, fontWeight: FontWeight.w500);

final appTheme = ThemeData(
  useMaterial3: true,
  fontFamily: 'InstrumentSans',
  colorScheme: ColorScheme.fromSeed(
      seedColor: C.primary, primary: C.primary, surface: C.surface, error: C.error),
  scaffoldBackgroundColor: C.background,
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: C.surface,
    isDense: true,
    hintStyle: const TextStyle(color: C.muted),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
    border: _border(C.outline),
    enabledBorder: _border(C.outline),
    focusedBorder: _border(C.primary),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        shape: _shape,
        textStyle: _buttonText),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        backgroundColor: C.surface,
        foregroundColor: C.onSurface,
        side: const BorderSide(color: C.outline),
        shape: _shape,
        textStyle: _buttonText),
  ),
);

ThemeData buildTheme() => appTheme;