import 'package:material_ui/material_ui.dart';

const kFont = 'Lato';

const kPrimary = Color(0xFF5E83A0);
const kDark = Color(0xFF1E2A3A);
const kGrey = Color(0xFF3F4A5A);
const kMuted = Color(0xFF8A97A8);
const kBackground = Color(0xFFEAF3FB);
const kInactive = Color(0xFFA9BACB);
const kFieldFill = Color(0xFFF3F5F9);
const kFieldBorder = Color(0xFFD5DCE6);

const kHeadingStyle =
    TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: kDark);

OutlineInputBorder _fieldBorder(Color color) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(15),
    borderSide: BorderSide(color: color),
  );
}

ThemeData getApplicationTheme() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: kFont,
    colorScheme: ColorScheme.fromSeed(seedColor: kPrimary, primary: kPrimary),
    scaffoldBackgroundColor: kBackground,
    textTheme: const TextTheme(
      headlineLarge:
          TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: kDark),
      headlineMedium:
          TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: kDark),
      titleLarge:
          TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: kDark),
      titleSmall:
          TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: kDark),
      bodySmall: TextStyle(fontSize: 12, color: kGrey),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: kFieldFill,
      enabledBorder: _fieldBorder(kFieldBorder),
      focusedBorder: _fieldBorder(kPrimary),
      errorBorder: _fieldBorder(Colors.redAccent),
      focusedErrorBorder: _fieldBorder(Colors.redAccent),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: kGrey),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: kBackground,
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: kFont,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: kDark,
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 3,
      shadowColor: kPrimary.withValues(alpha: 0.25),
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        elevation: 0,
        textStyle: const TextStyle(
          fontFamily: kFont,
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: kBackground,
      selectedItemColor: kPrimary,
      unselectedItemColor: kMuted,
      selectedLabelStyle: TextStyle(fontFamily: kFont, fontSize: 11),
      unselectedLabelStyle: TextStyle(fontFamily: kFont, fontSize: 11),
    ),
  );
}