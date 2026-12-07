import 'package:econoris_app/domain/models/categories/category.dart';
import 'package:econoris_app/domain/models/categories/category_catalog.dart';
import 'package:econoris_app/ui/analysis/widgets/icon_badge.dart';
import 'package:econoris_app/ui/core/ui/categories/category_display.dart';
import 'package:econoris_app/ui/core/ui/categories/view_models/category_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Icon of a category on a disc of the color of the category in the chart:
/// it ties a row of the analysis to its slice of the chart.
class CategoryIconBadge extends ConsumerWidget {
  const CategoryIconBadge({
    super.key,
    required this.category,
    required this.color,
  });

  /// The category, or null for the operations whose category is unknown.
  final Category? category;

  /// Color of the category in the chart.
  final Color color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /* The analysis is only shown once the categories are loaded */
    final categoryCatalog =
        ref.watch(categoryViewModelProvider).value ?? CategoryCatalog.empty();

    return IconBadge(
      icon: categoryIconOf(categoryCatalog, category),
      color: color,
    );
  }
}
