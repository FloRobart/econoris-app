import 'package:flutter/material.dart';

/* Colors of a good news written as a text: darker than the success color of the theme,
   so that they keep a 4.5:1 contrast with the cards of their theme */
const Color _lightThemeGoodNewsColor = Color(0xFF006C10);
const Color _darkThemeGoodNewsColor = Color(0xFF53C556);

/// Color of a text that tells a good news: fewer expenses, more incomes, more money put aside.
Color goodNewsColorOf(ThemeData theme) {
  return switch (theme.brightness) {
    Brightness.dark => _darkThemeGoodNewsColor,
    Brightness.light => _lightThemeGoodNewsColor,
  };
}
