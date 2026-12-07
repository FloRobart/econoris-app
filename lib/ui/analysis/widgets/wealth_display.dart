import 'package:econoris_app/ui/analysis/view_models/wealth_balances.dart';
import 'package:econoris_app/ui/analysis/widgets/category_chart_palette.dart';
import 'package:econoris_app/ui/analysis/widgets/icon_badge.dart';
import 'package:flutter/material.dart';

/// Name of the dividends and of the interests paid to the account.
const String investmentIncomeLabel = 'Intérêts et dividendes';

/// Icons of the categories of the patrimony, by code. Unlike in the rest of the application, the sub-categories
/// have their own icon: every row of a group has the color of its group, and the icons tell them apart.
const Map<String, IconData> _wealthCategoryIcons = {
  'savings_accounts': Icons.savings_outlined,
  'savings_housing': Icons.house_outlined,
  'savings_employee': Icons.badge_outlined,
  'savings_retirement': Icons.beach_access_outlined,
  'investment_real_estate': Icons.apartment_outlined,
  'investment_stocks': Icons.show_chart,
  'investment_crypto': Icons.currency_bitcoin,
  'investment_collectibles': Icons.collections_outlined,
  'investment_life_insurance': Icons.shield_outlined,
  'investment_precious_metals': Icons.diamond_outlined,
  'investment_crowdfunding': Icons.groups_outlined,
};

/// How the groups of the patrimony are shown.
extension WealthGroupDisplay on WealthGroup {
  /// Name of the group.
  String get label {
    return switch (this) {
      WealthGroup.savings => 'Épargne',
      WealthGroup.investments => 'Investissements',
      WealthGroup.loansToRelatives => 'Prêts à des proches',
    };
  }

  /// Icon of the group, and of its categories that have no icon of their own.
  IconData get icon {
    return switch (this) {
      WealthGroup.savings => Icons.savings_outlined,
      WealthGroup.investments => Icons.trending_up,
      WealthGroup.loansToRelatives => Icons.handshake_outlined,
    };
  }

  /// Name of the money put in the group: money lent, for a loan.
  String get depositLabel {
    return switch (this) {
      WealthGroup.loansToRelatives => 'Prêté',
      WealthGroup.savings || WealthGroup.investments => 'Versé',
    };
  }

  /// Name of the money taken back out of the group: money paid back, for a loan.
  String get withdrawalLabel {
    return switch (this) {
      WealthGroup.loansToRelatives => 'Remboursé',
      WealthGroup.savings || WealthGroup.investments => 'Retiré',
    };
  }

  /// Color of the group in the chart and in the list of the patrimony, in the theme of [brightness].
  /// Unlike the categories of the budget, each group keeps its color whatever its size:
  /// the first colors of the palette, in the order of the groups.
  Color colorIn(Brightness brightness) {
    return CategoryChartPalette.colorOfRank(index, brightness);
  }
}

/// The name of a category of the patrimony. The operations put in a category that has sub-categories,
/// rather than in one of them, are named after it: "Épargne sans sous-catégorie".
String wealthCategoryLabelOf(WealthCategoryBalance categoryBalance) {
  final category = categoryBalance.category;
  if (category.children.isEmpty) {
    return category.label;
  }

  return '${category.label} sans sous-catégorie';
}

/// A dot in the color of a group of the patrimony: it ties a legend or a title to the area of the group in the chart.
class WealthGroupDot extends StatelessWidget {
  const WealthGroupDot({super.key, required this.group});

  static const double _size = 10;

  final WealthGroup group;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _size,
      height: _size,
      decoration: BoxDecoration(
        color: group.colorIn(Theme.of(context).brightness),
        shape: BoxShape.circle,
      ),
    );
  }
}

/// The badge of a category of the patrimony: its own icon, or the icon of its group, on the color of its group.
class WealthCategoryBadge extends StatelessWidget {
  const WealthCategoryBadge({super.key, required this.categoryBalance});

  final WealthCategoryBalance categoryBalance;

  @override
  Widget build(BuildContext context) {
    final group = categoryBalance.group;

    return IconBadge(
      icon: _wealthCategoryIcons[categoryBalance.category.code] ?? group.icon,
      color: group.colorIn(Theme.of(context).brightness),
    );
  }
}

/// The badge of the dividends and of the interests. They are out of the patrimony,
/// so they take the color of the application rather than the color of a group.
class InvestmentIncomeBadge extends StatelessWidget {
  const InvestmentIncomeBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return IconBadge(
      icon: Icons.payments_outlined,
      color: Theme.of(context).colorScheme.primaryContainer,
    );
  }
}
