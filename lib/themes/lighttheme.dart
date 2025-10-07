import 'package:flutter/material.dart';

// الألوان الأساسية اللي طلبتها
const Color kAliceBlue = Color(0xFF0A3B52); // appbar / primary
const Color kIndianRed = Color(0xFFE9545F); // accent / secondary

// ألوان داعمة (يمكن تعديلها لو حبيت تدرجات مختلفة)
const Color kScaffoldBg = Color(
  0xFFF6FBFF,
); // خلفية عامة فاتحة (نقحها لو عايز أقل زرقة)
const Color kSurface = Color(0xFFFFFFFF);
const Color kOnPrimary = Colors.white;
const Color kOnSecondary = Colors.white;
const Color kOnSurface = Color(0xFF0B1A23); // لون نص أساسي داكن

final ThemeData detailedLightTheme = ThemeData.light().copyWith(
  // ----- Color scheme -----
  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary: kAliceBlue,
    onPrimary: kOnPrimary,
    secondary: kIndianRed,
    onSecondary: kOnSecondary,
    error: Colors.red.shade700,
    onError: Colors.white,
    background: kScaffoldBg,
    onBackground: kOnSurface,
    surface: kSurface,
    onSurface: kOnSurface,
  ),

  // ----- Scaffold & AppBar -----
  scaffoldBackgroundColor: kScaffoldBg,
  appBarTheme: AppBarTheme(
    backgroundColor: kAliceBlue,
    foregroundColor: kOnPrimary, // الأيقونات والنص في AppBar
    elevation: 2,
    centerTitle: false,
    titleTextStyle: TextStyle(
      color: kOnPrimary,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    iconTheme: IconThemeData(color: kOnPrimary),
    systemOverlayStyle: null,
  ),

  // ----- Text theme -----
  textTheme: TextTheme(
    displayLarge: TextStyle(
      fontSize: 36,
      fontWeight: FontWeight.bold,
      color: kOnSurface,
    ),
    displayMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      color: kOnSurface,
    ),
    titleLarge: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: kOnSurface,
    ),
    bodyLarge: TextStyle(fontSize: 16, color: kOnSurface, height: 1.4),
    bodyMedium: TextStyle(fontSize: 14, color: kOnSurface, height: 1.3),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: kAliceBlue,
    ),
  ),

  // ----- Buttons -----
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: kAliceBlue,
      foregroundColor: kOnPrimary,
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      elevation: 2,
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: kAliceBlue,
      textStyle: TextStyle(fontWeight: FontWeight.w600),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: kAliceBlue,
      side: BorderSide(color: kAliceBlue.withOpacity(0.9)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: kIndianRed,
    foregroundColor: kOnSecondary,
    elevation: 4,
  ),

  // ----- Cards / Surfaces -----
  cardTheme: CardThemeData(
    color: kSurface,
    elevation: 2,
    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 6),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),

  // ----- Inputs -----
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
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
    hintStyle: TextStyle(color: Colors.grey.shade500),
  ),

  // ----- Icons / Dividers / Chips -----
  iconTheme: IconThemeData(color: kAliceBlue),
  dividerTheme: DividerThemeData(color: Colors.grey.shade300, thickness: 1),

  chipTheme: ChipThemeData(
    backgroundColor: Colors.grey.shade100,
    labelStyle: TextStyle(color: kOnSurface),
    selectedColor: kAliceBlue.withOpacity(0.12),
    secondarySelectedColor: kIndianRed.withOpacity(0.12),
    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  ),

  // ----- Bottom navigation / App bar -----
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: kSurface,
    selectedItemColor: kAliceBlue,
    unselectedItemColor: Colors.grey.shade600,
    selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
  ),

  // ----- SnackBar -----
  snackBarTheme: SnackBarThemeData(
    backgroundColor: kAliceBlue,
    contentTextStyle: TextStyle(color: kOnPrimary),
    actionTextColor: kIndianRed,
  ),

  // ----- Dialog theme -----
  dialogTheme: DialogThemeData(
    backgroundColor: kSurface,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    titleTextStyle: TextStyle(
      color: kOnSurface,
      fontSize: 18,
      fontWeight: FontWeight.w700,
    ),
    contentTextStyle: TextStyle(color: kOnSurface, fontSize: 14),
  ),
);
//////////////

// الألوان الأساسية
const Color kPeanut = Color(0xFF752A13); // AppBar / Primary
const Color kCremeBrulee = Color(0xFFFFEBA6); // Accent / Secondary

// ألوان داعمة
const Color kScaffoldBg1 = Color(0xFFFFFAF0); // خلفية عامة فاتحة دافئة
const Color kSurface1 = Color(0xFFFFFFFF);
const Color kOnPrimary1 = Colors.white;
const Color kOnSecondary1 = Colors.black87;
const Color kOnSurface1 = Color(0xFF1C1C1C); // نص داكن واضح

final ThemeData lightPeanutTheme = ThemeData.light().copyWith(
  // ----- Color scheme -----
  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary: kPeanut,
    onPrimary: kOnPrimary1,
    secondary: kCremeBrulee,
    onSecondary: kOnSecondary1,
    error: Colors.red.shade700,
    onError: Colors.white,
    background: kScaffoldBg1,
    onBackground: kOnSurface1,
    surface: kSurface1,
    onSurface: kOnSurface1,
  ),

  // ----- Scaffold & AppBar -----
  scaffoldBackgroundColor: kScaffoldBg,
  appBarTheme: AppBarTheme(
    backgroundColor: kPeanut,
    foregroundColor: kOnPrimary1,
    elevation: 2,
    centerTitle: false,
    titleTextStyle: TextStyle(
      color: kOnPrimary1,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    iconTheme: IconThemeData(color: kOnPrimary1),
  ),

  // ----- Text theme -----
  textTheme: TextTheme(
    displayLarge: TextStyle(
      fontSize: 36,
      fontWeight: FontWeight.bold,
      color: kOnSurface1,
    ),
    displayMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      color: kOnSurface1,
    ),
    titleLarge: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: kOnSurface1,
    ),
    bodyLarge: TextStyle(fontSize: 16, color: kOnSurface1, height: 1.4),
    bodyMedium: TextStyle(fontSize: 14, color: kOnSurface1, height: 1.3),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: kPeanut,
    ),
  ),

  // ----- Buttons -----
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: kPeanut,
      foregroundColor: kOnPrimary1,
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      elevation: 2,
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: kPeanut,
      textStyle: TextStyle(fontWeight: FontWeight.w600),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: kPeanut,
      side: BorderSide(color: kPeanut.withOpacity(0.9)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: kCremeBrulee,
    foregroundColor: kOnSecondary1,
    elevation: 4,
  ),

  // ----- Cards / Surfaces -----
  cardTheme: CardThemeData(
    color: kSurface1,
    elevation: 2,
    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 6),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),

  // ----- Inputs -----
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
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
    hintStyle: TextStyle(color: Colors.grey.shade600),
  ),

  // ----- Icons / Dividers / Chips -----
  iconTheme: IconThemeData(color: kPeanut),
  dividerTheme: DividerThemeData(color: Colors.brown.shade200, thickness: 1),

  chipTheme: ChipThemeData(
    backgroundColor: Colors.brown.shade50,
    labelStyle: TextStyle(color: kOnSurface1),
    selectedColor: kPeanut.withOpacity(0.15),
    secondarySelectedColor: kCremeBrulee.withOpacity(0.15),
    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  ),

  // ----- Bottom navigation -----
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: kSurface1,
    selectedItemColor: kPeanut,
    unselectedItemColor: Colors.grey.shade600,
    selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
  ),

  // ----- SnackBar -----
  snackBarTheme: SnackBarThemeData(
    backgroundColor: kPeanut,
    contentTextStyle: TextStyle(color: kOnPrimary1),
    actionTextColor: kCremeBrulee,
  ),

  // ----- Dialog theme -----
  dialogTheme: DialogThemeData(
    backgroundColor: kSurface1,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    titleTextStyle: TextStyle(
      color: kOnSurface1,
      fontSize: 18,
      fontWeight: FontWeight.w700,
    ),
    contentTextStyle: TextStyle(color: kOnSurface1, fontSize: 14),
  ),
);
