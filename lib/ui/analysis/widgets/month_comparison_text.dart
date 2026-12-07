import 'package:econoris_app/ui/analysis/view_models/category_analysis.dart';
import 'package:econoris_app/ui/core/ui/utils/format_percent.dart';
import 'package:flutter/material.dart';

/* Colors of a change that is good news, written as a text: darker than the success color of the theme,
   so that they keep a 4.5:1 contrast with the cards of their theme */
const Color _lightThemeGoodNewsColor = Color(0xFF006C10);
const Color _darkThemeGoodNewsColor = Color(0xFF53C556);

/// How a change since the previous month is shown.
typedef _ChangeLook = ({IconData icon, String text, Color color});

/// Change of an amount since the previous month, with an arrow: "+12 % vs mois précédent".
/// Its color tells whether the change is good news: fewer expenses, or more incomes.
/// The arrow and the sign tell the direction too, so that the color is never the only clue.
class MonthComparisonText extends StatelessWidget {
  const MonthComparisonText({
    super.key,
    required this.change,
    required this.cashFlow,
    this.namesPreviousMonth = true,
  });

  /// Change since the previous month, as a ratio: 0.12 for 12 % more.
  /// Null when there was nothing to compare with in the previous month.
  final double? change;

  /// The flow of the amount: more expenses is bad news, more incomes is good news.
  final CashFlow cashFlow;

  /// Whether the text ends with the month it compares with: " vs mois précédent".
  final bool namesPreviousMonth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final changeLook = _lookOf(change, theme);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(changeLook.icon, size: 16, color: changeLook.color),

        const SizedBox(width: 4),

        Flexible(
          child: Text(
            changeLook.text,
            style: theme.textTheme.bodySmall?.copyWith(
              color: changeLook.color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  /// The arrow, the text and the color of [changeRatio].
  _ChangeLook _lookOf(double? changeRatio, ThemeData theme) {
    final neutralColor = theme.colorScheme.onSurfaceVariant;

    if (changeRatio == null) {
      return (
        icon: Icons.auto_awesome_outlined,
        text: 'Nouveau ce mois-ci',
        color: neutralColor,
      );
    }

    final changePercent = percentOf(changeRatio);
    if (changePercent == 0) {
      return (icon: Icons.trending_flat, text: 'Stable', color: neutralColor);
    }

    final isIncrease = changePercent > 0;

    return (
      icon: isIncrease
          ? Icons.arrow_upward_rounded
          : Icons.arrow_downward_rounded,
      text: _textOf(changeRatio),
      color: _isGoodNews(isIncrease)
          ? _goodNewsColorOf(theme)
          : theme.colorScheme.error,
    );
  }

  /// The change written out, followed by the month it compares with when [namesPreviousMonth].
  String _textOf(double changeRatio) {
    final changeText = formatChange(changeRatio);
    if (!namesPreviousMonth) {
      return changeText;
    }

    return '$changeText vs mois précédent';
  }

  /// Whether a change is good news: fewer expenses, or more incomes.
  bool _isGoodNews(bool isIncrease) {
    return switch (cashFlow) {
      CashFlow.expenses => !isIncrease,
      CashFlow.incomes => isIncrease,
    };
  }

  static Color _goodNewsColorOf(ThemeData theme) {
    return switch (theme.brightness) {
      Brightness.dark => _darkThemeGoodNewsColor,
      Brightness.light => _lightThemeGoodNewsColor,
    };
  }
}
