import 'package:flutter/material.dart';

/// A note at the bottom of a card of the analysis, after an info icon: what the analysis leaves out, and why.
class AnalysisNotice extends StatelessWidget {
  const AnalysisNotice(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mutedColor = theme.colorScheme.onSurfaceVariant;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline, size: 18, color: mutedColor),

        const SizedBox(width: 8),

        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodySmall?.copyWith(color: mutedColor),
          ),
        ),
      ],
    );
  }
}
