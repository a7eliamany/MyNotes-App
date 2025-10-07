import 'package:flutter/material.dart';

// ---------- Colors ----------
const Color kAliceBlue = Color(0xFF0A3B52); // primary
const Color kIndianRed = Color(0xFFE9545F); // secondary

// ألوان دارك مخصصة
const Color kDarkBackground = Color(0xFF0E1418);
const Color kDarkSurface = Color(0xFF1A232A);
const Color kDarkOnSurface = Color(0xFFE6EAF0);

final ThemeData detailedDarkTheme = ThemeData.dark().copyWith(
  // ----- Color Scheme -----
  colorScheme: ColorScheme(
    brightness: Brightness.dark,
    primary: kAliceBlue,
    onPrimary: Colors.white,
    secondary: kIndianRed,
    onSecondary: Colors.white,
    error: Colors.red.shade400,
    onError: Colors.white,
    background: kDarkBackground,
    onBackground: kDarkOnSurface,
    surface: kDarkSurface,
    onSurface: kDarkOnSurface,
  ),

  scaffoldBackgroundColor: kDarkBackground,

  appBarTheme: AppBarTheme(
    backgroundColor: kAliceBlue,
    foregroundColor: Colors.white,
    elevation: 2,
    centerTitle: false,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    iconTheme: IconThemeData(color: Colors.white),
  ),

  textTheme: ThemeData.dark().textTheme.copyWith(
    displayLarge: TextStyle(
      fontSize: 36,
      fontWeight: FontWeight.bold,
      color: kDarkOnSurface,
    ),
    displayMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      color: kDarkOnSurface,
    ),
    titleLarge: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: kDarkOnSurface,
    ),
    bodyLarge: TextStyle(fontSize: 16, color: kDarkOnSurface, height: 1.4),
    bodyMedium: TextStyle(fontSize: 14, color: kDarkOnSurface, height: 1.3),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: kAliceBlue,
    ),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: kAliceBlue,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: TextStyle(fontWeight: FontWeight.w600),
    ),
  ),

  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: kIndianRed,
    foregroundColor: Colors.white,
    elevation: 4,
  ),

  cardTheme: CardThemeData(
    color: kDarkSurface,
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 6),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: kDarkSurface,
    contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: kAliceBlue, width: 1.5),
    ),
    labelStyle: TextStyle(color: kAliceBlue),
    hintStyle: TextStyle(color: Colors.grey.shade400),
  ),

  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: kDarkSurface,
    selectedItemColor: kAliceBlue,
    unselectedItemColor: Colors.grey.shade400,
    selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
  ),

  snackBarTheme: SnackBarThemeData(
    backgroundColor: kAliceBlue,
    contentTextStyle: TextStyle(color: Colors.white),
    actionTextColor: kIndianRed,
  ),
);

// ---------- Colors ----------
const Color kPeanut = Color(0xFF752A13);
const Color kCremeBrulee = Color(0xFFFFEBA6);

// ألوان دارك مخصصة
const Color kDarkBgPeanut = Color(0xFF1B1614);
const Color kDarkSurfacePeanut = Color(0xFF26201E);
const Color kDarkOnSurfaceP = Color(0xFFE8E4E1);

final ThemeData darkPeanutTheme = ThemeData.dark().copyWith(
  colorScheme: ColorScheme(
    brightness: Brightness.dark,
    primary: kPeanut,
    onPrimary: Colors.white,
    secondary: kCremeBrulee,
    onSecondary: Colors.black87,
    error: Colors.red.shade400,
    onError: Colors.white,
    background: kDarkBgPeanut,
    onBackground: kDarkOnSurfaceP,
    surface: kDarkSurfacePeanut,
    onSurface: kDarkOnSurfaceP,
  ),

  scaffoldBackgroundColor: kDarkBgPeanut,

  appBarTheme: AppBarTheme(
    backgroundColor: kPeanut,
    foregroundColor: Colors.white,
    elevation: 2,
    centerTitle: false,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    iconTheme: IconThemeData(color: Colors.white),
  ),

  textTheme: ThemeData.dark().textTheme.copyWith(
    displayLarge: TextStyle(
      fontSize: 36,
      fontWeight: FontWeight.bold,
      color: kDarkOnSurfaceP,
    ),
    displayMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      color: kDarkOnSurfaceP,
    ),
    titleLarge: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: kDarkOnSurfaceP,
    ),
    bodyLarge: TextStyle(fontSize: 16, color: kDarkOnSurfaceP, height: 1.4),
    bodyMedium: TextStyle(fontSize: 14, color: kDarkOnSurfaceP, height: 1.3),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: kPeanut,
    ),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: kPeanut,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: TextStyle(fontWeight: FontWeight.w600),
    ),
  ),

  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: kCremeBrulee,
    foregroundColor: Colors.black87,
    elevation: 4,
  ),

  cardTheme: CardThemeData(
    color: kDarkSurfacePeanut,
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 6),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: kDarkSurfacePeanut,
    contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: kPeanut, width: 1.5),
    ),
    labelStyle: TextStyle(color: kPeanut),
    hintStyle: TextStyle(color: Colors.grey.shade400),
  ),

  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: kDarkSurfacePeanut,
    selectedItemColor: kPeanut,
    unselectedItemColor: Colors.grey.shade400,
    selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
  ),

  snackBarTheme: SnackBarThemeData(
    backgroundColor: kPeanut,
    contentTextStyle: TextStyle(color: Colors.white),
    actionTextColor: kCremeBrulee,
  ),
);

/// ===============================
///      BURGUNDY DARK PALETTE
/// ===============================

class BurgundyDarkPalette {
  // برجندي غامق فعلي (أحمر خمري عميق)
  static const MaterialColor burgundy = MaterialColor(0xFF5C1A23, <int, Color>{
    50: Color(0xFFF6EAEA),
    100: Color(0xFFE8C0C3),
    200: Color(0xFFD99399),
    300: Color(0xFFCA656F),
    400: Color(0xFFBB414F),
    500: Color(0xFF5C1A23), // اللون الأساسي الغامق
    600: Color(0xFF51171F),
    700: Color(0xFF45131A),
    800: Color(0xFF390F16),
    900: Color(0xFF2C0B11),
  });

  // باقي الألوان للدارك
  static const Color bg = Color(0xFF121212);
  static const Color surface = Color(0xFF1B1416); // لمسة برجندي في الخلفية
  static const Color text = Color(0xFFEAEAEA);
  static const Color subText = Color(0xFFB0B0B0);

  static const Color success = Color(0xFF4ADE80);
  static const Color warning = Color(0xFFFACC15);
  static const Color error = Color(0xFFF87171);
}

final ThemeData burgundyDarkTheme = ThemeData(
  brightness: Brightness.dark,
  primarySwatch: BurgundyDarkPalette.burgundy,
  colorScheme: ColorScheme.dark(
    primary: BurgundyDarkPalette.burgundy.shade500, // برجندي قوي
    onPrimary: Colors.white,
    secondary: BurgundyDarkPalette.burgundy.shade300,
    onSecondary: Colors.white,
    background: BurgundyDarkPalette.bg,
    surface: BurgundyDarkPalette.surface,
    onBackground: BurgundyDarkPalette.text,
    onSurface: BurgundyDarkPalette.text,
    error: BurgundyDarkPalette.error,
    onError: Colors.white,
  ),
  scaffoldBackgroundColor: BurgundyDarkPalette.bg,

  // AppBar بلون برجندي غامق صريح
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF5C1A23), // برجندي غامق واضح
    foregroundColor: Colors.white,
    elevation: 0,
  ),

  cardTheme: CardThemeData(
    color: BurgundyDarkPalette.surface,
    elevation: 2,
    shadowColor: Colors.black.withOpacity(0.3),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),

  textTheme:
      const TextTheme(
        bodyLarge: TextStyle(fontSize: 16),
        bodyMedium: TextStyle(fontSize: 14),
        titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      ).apply(
        bodyColor: BurgundyDarkPalette.text,
        displayColor: BurgundyDarkPalette.text,
      ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: BurgundyDarkPalette.burgundy.shade500,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: BurgundyDarkPalette.surface,
    labelStyle: TextStyle(color: BurgundyDarkPalette.subText),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: BurgundyDarkPalette.subText),
    ),
  ),
);
