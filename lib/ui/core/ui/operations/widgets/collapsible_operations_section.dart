import 'package:flutter/material.dart';

/// Section of operations with a clickable title, which folds or unfolds the content under it.
class CollapsibleOperationsSection extends StatefulWidget {
  const CollapsibleOperationsSection({
    super.key,
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.child,
    this.initiallyExpanded = true,
  });

  final String title;
  final IconData icon;
  final Color iconColor;

  /// Content shown under the title while the section is unfolded.
  final Widget child;

  /// Whether the section is unfolded when it first appears.
  final bool initiallyExpanded;

  @override
  State<CollapsibleOperationsSection> createState() =>
      _CollapsibleOperationsSectionState();
}

class _CollapsibleOperationsSectionState
    extends State<CollapsibleOperationsSection> {
  static const Duration _animationDuration = Duration(milliseconds: 200);

  late bool _isExpanded = widget.initiallyExpanded;

  void _toggleExpanded() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final double titleIconSize =
        (theme.textTheme.titleLarge?.fontSize ?? 22) + 2;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        /* The whole title row is the tap target, so that the section is easy to fold on a phone */
        Semantics(
          button: true,
          expanded: _isExpanded,
          child: InkWell(
            onTap: _toggleExpanded,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Icon(
                    widget.icon,
                    color: widget.iconColor,
                    size: titleIconSize,
                  ),

                  const SizedBox(width: 8),

                  Expanded(
                    child: Text(
                      widget.title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),

                  /* The chevron points down when unfolded and right when folded */
                  AnimatedRotation(
                    turns: _isExpanded ? 0 : -0.25,
                    duration: _animationDuration,
                    child: Icon(
                      Icons.expand_more_rounded,
                      color: theme.colorScheme.primary,
                      size: titleIconSize,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        /* The content is only built while unfolded, so a folded section costs nothing */
        AnimatedSize(
          duration: _animationDuration,
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: _isExpanded
              ? Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: widget.child,
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}
