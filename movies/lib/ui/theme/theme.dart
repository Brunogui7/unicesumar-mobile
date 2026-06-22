import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Dark colors
const screenBackground = Color(0xFF111111);
const searchBarBackground = Color(0xFF1E1E1E);
const primaryButton = Color(0xFFD9D9D9);
const posterBorder = Color(0xFFB5A9A9);
const buttonGrey = Color(0xFF504F4F);

// Light colors
const lightScreenBackground = Color(0xFFFFFFFF);
const lightSearchBarBackground = Color(0xFFF1F1F1);
const lightPosterBorder = Color(0xFFE0E0E0);
const lightButtonGrey = Color(0xFF666666);

var roboto = GoogleFonts.roboto();

var largeTitle = roboto.copyWith(
  fontSize: 24,
  fontWeight: FontWeight.w600,
  color: Colors.white,
);
var heading1 = roboto.copyWith(
  fontSize: 20,
  fontWeight: FontWeight.w600,
  color: Colors.white,
);
var heading2 = roboto.copyWith(
  fontSize: 18,
  fontWeight: FontWeight.w600,
  color: Colors.white,
);
var body1Regular = roboto.copyWith(
  fontSize: 16,
  fontWeight: FontWeight.w400,
  color: Colors.white,
);
var body1Bold = roboto.copyWith(
  fontSize: 16,
  fontWeight: FontWeight.w700,
  color: Colors.white,
);
var body2Regular = roboto.copyWith(
  fontSize: 14,
  fontWeight: FontWeight.w400,
  color: Colors.white,
);
var body2Bold = roboto.copyWith(
  fontSize: 14,
  fontWeight: FontWeight.w700,
  color: Colors.white,
);
var caption = roboto.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w400,
  color: Colors.white,
);
var body3Regular = roboto.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w400,
  color: Colors.white,
);
var body3Bold = roboto.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w700,
  color: Colors.white,
);
var verySmallText = roboto.copyWith(
  fontSize: 10,
  fontWeight: FontWeight.w400,
  color: Colors.white,
);

TextTheme _createTextTheme(Color textColor) {
  final base = GoogleFonts.roboto();

  final largeTitleStyle = base.copyWith(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: textColor,
  );

  final heading1Style = base.copyWith(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: textColor,
  );

  final heading2Style = base.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: textColor,
  );

  final body1RegularStyle = base.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: textColor,
  );

  final body1BoldStyle = base.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: textColor,
  );

  final body2RegularStyle = base.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: textColor,
  );

  final body2BoldStyle = base.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: textColor,
  );

  final body3RegularStyle = base.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textColor,
  );

  final body3BoldStyle = base.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: textColor,
  );

  final captionStyle = base.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textColor,
  );

  return Typography.material2021().englishLike.copyWith(
        headlineLarge: heading1Style,
        headlineMedium: heading2Style,
        headlineSmall: body2RegularStyle,
        titleLarge: largeTitleStyle,
        titleMedium: heading2Style,
        titleSmall: body2BoldStyle,
        bodyLarge: body1RegularStyle,
        bodyMedium: body2RegularStyle,
        bodySmall: body3RegularStyle,
        labelLarge: body1BoldStyle,
        labelMedium: body2BoldStyle,
        labelSmall: captionStyle,
      );
}

ThemeData createDarkTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: screenBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: posterBorder,
      brightness: Brightness.dark,
    ).copyWith(
      primary: posterBorder,
      secondary: primaryButton,
      surface: screenBackground,
      onSurface: Colors.white,
    ),
    textTheme: _createTextTheme(Colors.white),
    appBarTheme: const AppBarTheme(
      backgroundColor: screenBackground,
      foregroundColor: Colors.white,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: searchBarBackground,
      hintStyle: TextStyle(color: posterBorder),
      border: OutlineInputBorder(),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: searchBarBackground,
      labelTextStyle:
          WidgetStateTextStyle.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(color: Colors.white);
        }
        return const TextStyle(color: posterBorder);
      }),
      iconTheme: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: Colors.white);
        }
        return const IconThemeData(color: posterBorder);
      }),
      indicatorColor: posterBorder,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: searchBarBackground,
      selectedItemColor: Colors.white,
      unselectedLabelStyle: TextStyle(color: posterBorder),
      showUnselectedLabels: true,
      unselectedItemColor: posterBorder,
    ),
  );
}

ThemeData createLightTheme() {
  return ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightScreenBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: buttonGrey,
      brightness: Brightness.light,
    ).copyWith(
      primary: buttonGrey,
      secondary: lightButtonGrey,
      surface: lightScreenBackground,
      onSurface: Colors.black,
    ),
    textTheme: _createTextTheme(Colors.black),
    appBarTheme: const AppBarTheme(
      backgroundColor: lightScreenBackground,
      foregroundColor: Colors.black,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: lightSearchBarBackground,
      hintStyle: TextStyle(color: lightButtonGrey),
      border: OutlineInputBorder(),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: lightSearchBarBackground,
      labelTextStyle:
          WidgetStateTextStyle.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(color: Colors.black);
        }
        return const TextStyle(color: lightButtonGrey);
      }),
      iconTheme: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: Colors.black);
        }
        return const IconThemeData(color: lightButtonGrey);
      }),
      indicatorColor: lightPosterBorder,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: lightSearchBarBackground,
      selectedItemColor: Colors.black,
      unselectedLabelStyle: TextStyle(color: lightButtonGrey),
      showUnselectedLabels: true,
      unselectedItemColor: lightButtonGrey,
    ),
  );
}

// Mantém compatibilidade com partes antigas do app que chamam createTheme().
ThemeData createTheme() {
  return createDarkTheme();
}