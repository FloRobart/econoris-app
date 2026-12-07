import 'package:econoris_app/ui/analysis/view_models/wealth_balances.dart';
import 'package:econoris_app/ui/analysis/widgets/good_news_color.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:econoris_app/ui/core/ui/utils/format_date.dart';
import 'package:flutter/material.dart';

/// How the money moved during a month is shown.
typedef _NetDepositLook = ({IconData icon, String amountText, Color color});

/// Money put in the patrimony during the month shown, minus the money taken back out: "+300.00 € ce mois-ci".
/// The arrow tells the direction too, so that the color is never the only clue.
class WealthNetDepositText extends StatelessWidget {
  const WealthNetDepositText({
    super.key,
    required this.month,
    required this.isCurrentMonth,
  });

  final WealthMonth month;
  final bool isCurrentMonth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final netDepositLook = _lookOf(theme);

    return Row(
      children: [
        Icon(netDepositLook.icon, size: 16, color: netDepositLook.color),

        const SizedBox(width: 4),

        Expanded(
          child: Text(
            '${netDepositLook.amountText} ${_periodText()}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: netDepositLook.color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  /// The arrow, the amount and the color of the money moved: money put in is good news for the patrimony,
  /// money taken back out is shown without judgement, as it can pay for a project.
  _NetDepositLook _lookOf(ThemeData theme) {
    final mutedColor = theme.colorScheme.onSurfaceVariant;
    final netDepositInCents = (month.netDeposit * 100).round();

    if (netDepositInCents == 0) {
      return (
        icon: Icons.trending_flat,
        amountText: 'Aucun mouvement',
        color: mutedColor,
      );
    }

    if (netDepositInCents < 0) {
      return (
        icon: Icons.arrow_downward_rounded,
        amountText: formatAmount(month.netDeposit),
        color: mutedColor,
      );
    }

    return (
      icon: Icons.arrow_upward_rounded,
      amountText: formatAmount(month.netDeposit),
      color: goodNewsColorOf(theme),
    );
  }

  /// The month of the money moved: "ce mois-ci", or "en mars 2025".
  String _periodText() {
    if (isCurrentMonth) {
      return 'ce mois-ci';
    }

    return 'en ${formatDate(month.month, customFormat: 'MMMM yyyy')}';
  }
}
