// Purpose: Shared colours and styles.
import 'package:material_ui/material_ui.dart';

const kPrimary = Color(0xFF3B6D11);
const kPrimaryLight = Color(0xFFEAF3DE);
const kBackground = Color(0xFFF1EFE8);
const kOutline = Color(0xFFD3D1C7);
const kText = Color(0xFF1C1C18);
const kMuted = Color(0xFF66655D);
const kBlue = Color(0xFF185FA5);
const kBlueLight = Color(0xFFE6F1FB);
const kTeal = Color(0xFF0F6E56);
const kTealLight = Color(0xFFE1F5EE);

const kHeading = TextStyle(fontFamily: 'Faustina', fontSize: 22, fontWeight: FontWeight.w500, color: kText);
const kSmall = TextStyle(fontSize: 13, color: kMuted, height: 1.4);

final _shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));
OutlineInputBorder _border(Color c) =>
    OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: c));

final appTheme = ThemeData(
  fontFamily: 'InstrumentSans',
  colorScheme: ColorScheme.fromSeed(
      seedColor: kPrimary, primary: kPrimary, surface: Colors.white, error: const Color(0xFFA32D2D)),
  scaffoldBackgroundColor: kBackground,
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    hintStyle: const TextStyle(color: kMuted),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
    border: _border(kOutline),
    enabledBorder: _border(kOutline),
    focusedBorder: _border(kPrimary),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48), shape: _shape),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        backgroundColor: Colors.white,
        foregroundColor: kText,
        side: const BorderSide(color: kOutline),
        shape: _shape),
  ),
);
