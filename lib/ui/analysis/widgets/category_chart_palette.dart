import 'package:flutter/material.dart';

/// Colors of the categories in the chart of the analysis and in the list under it, given by rank:
/// the largest category of the month takes the first color.
///
/// A color per category cannot work: there are more than twenty main categories, while no more than
/// six colors stay easy to tell apart, color blind people included. So the six largest categories
/// of the month have their own color, and the next ones share the grey of the other categories.
///
/// The light and the dark themes have their own steps of the same hues: blue, orange, teal, amber,
/// pink and green. Each step was checked against the card color of its theme with a palette validator:
/// lightness, gap between neighbouring colors for each kind of color blindness, and contrast.
/// A few light steps have less than a 3:1 contrast with the card: the list under the chart writes
/// each category with its amount and its share, so that no information is given by the color alone.
class CategoryChartPalette {
  CategoryChartPalette._();

  /// Number of the largest categories that have their own color.
  static const int coloredCategoriesCount = 6;

  /// Color shared by the categories after the colored ones, gathered under "Autres catégories" in the chart.
  static const Color otherCategoriesColor = Color(0xFF9E9E9E);

  static const List<Color> _lightThemeColors = [
    Color(0xFF257DE0),
    Color(0xFFF47230),
    Color(0xFF00B894),
    Color(0xFFF2A600),
    Color(0xFFEE7FAC),
    Color(0xFF008A17),
  ];

  static const List<Color> _darkThemeColors = [
    Color(0xFF338CED),
    Color(0xFFE76624),
    Color(0xFF00A888),
    Color(0xFFD28E05),
    Color(0xFFE24D8B),
    Color(0xFF0AAC23),
  ];

  /// Color of the category of rank [rank], 0 for the largest, in the theme of [brightness].
  static Color colorOfRank(int rank, Brightness brightness) {
    if (rank >= coloredCategoriesCount) {
      return otherCategoriesColor;
    }

    if (brightness == Brightness.dark) {
      return _darkThemeColors[rank];
    }

    return _lightThemeColors[rank];
  }
}
