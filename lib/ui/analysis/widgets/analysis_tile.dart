import 'package:flutter/material.dart';

/// Row of a list of the analysis, in a card: its badge, then its content. Tapping it opens its details.
class AnalysisTile extends StatelessWidget {
  const AnalysisTile({
    super.key,
    required this.leading,
    required this.content,
    required this.onTap,
  });

  /// The badge that ties the row to its part of the chart.
  final Widget leading;

  final Widget content;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              leading,

              const SizedBox(width: 12),

              Expanded(child: content),
            ],
          ),
        ),
      ),
    );
  }
}
