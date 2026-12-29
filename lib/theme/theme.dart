import 'package:material_ui/material_ui.dart';

OutlineInputBorder _inputBorder(Color color) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(15),
    borderSide: BorderSide(color: color),
  );
}

ThemeData getApplicationTheme() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Lato',
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF5E83A0),
      primary: const Color(0xFF5E83A0),
    ),
    scaffoldBackgroundColor: const Color(0xFFEAF3FB),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 34,
        fontWeight: FontWeight.bold,
        color: Color(0xFF1E2A3A),
      ),
      headlineMedium: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: Color(0xFF1E2A3A),
      ),
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Color(0xFF1E2A3A),
      ),
      titleSmall: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: Color(0xFF1E2A3A),
      ),
      bodySmall: TextStyle(fontSize: 12, color: Color(0xFF3F4A5A)),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: const Color(0xFFF3F5F9),
      enabledBorder: _inputBorder(const Color(0xFFD5DCE6)),
      focusedBorder: _inputBorder(const Color(0xFF5E83A0)),
      errorBorder: _inputBorder(Colors.redAccent),
      focusedErrorBorder: _inputBorder(Colors.redAccent),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: const Color(0xFF3F4A5A)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF5E83A0),
        foregroundColor: Colors.white,
        elevation: 0,
        textStyle: const TextStyle(
          fontFamily: 'Lato',
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFEAF3FB),
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: 'Lato',
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Color(0xFF1E2A3A),
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 3,
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Color(0xFFEAF3FB),
      selectedItemColor: Color(0xFF5E83A0),
      unselectedItemColor: Color(0xFF8A97A8),
      selectedLabelStyle: TextStyle(fontFamily: 'Lato', fontSize: 11),
      unselectedLabelStyle: TextStyle(fontFamily: 'Lato', fontSize: 11),
    ),
  );
}
