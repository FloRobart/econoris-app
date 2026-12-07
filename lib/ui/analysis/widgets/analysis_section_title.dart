import 'package:flutter/material.dart';

/// Title of a section of the analysis, in the style of the sections of the other screens.
class AnalysisSectionTitle extends StatelessWidget {
  const AnalysisSectionTitle({
    super.key,
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleColor = theme.colorScheme.primary;

    return Row(
      children: [
        Icon(
          icon,
          color: titleColor,
          size: (theme.textTheme.titleLarge?.fontSize ?? 22) + 2,
        ),

        const SizedBox(width: 8),

        Expanded(
          child: Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              color: titleColor,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}
