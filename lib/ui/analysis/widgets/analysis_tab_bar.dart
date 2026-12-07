import 'package:econoris_app/ui/analysis/view_models/analysis_tab_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Tabs of the analysis screen: the budget of a month, and the patrimony.
class AnalysisTabBar extends ConsumerStatefulWidget {
  const AnalysisTabBar({super.key});

  @override
  ConsumerState<AnalysisTabBar> createState() => _AnalysisTabBarState();
}

class _AnalysisTabBarState extends ConsumerState<AnalysisTabBar>
    with SingleTickerProviderStateMixin {
  static const double _tabHeight = 48;

  late final TabController _tabController;

  @override
  void initState() {
    super.initState();

    /* The tab chosen before stays chosen when the user comes back to the screen */
    _tabController = TabController(
      length: AnalysisTab.values.length,
      initialIndex: ref.read(analysisTabProvider).index,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _selectTab(int tabIndex) {
    ref.read(analysisTabProvider.notifier).select(AnalysisTab.values[tabIndex]);
  }

  @override
  Widget build(BuildContext context) {
    /* Another analysis screen, left open under this one, can choose the tab too */
    ref.listen(
      analysisTabProvider,
      (_, selectedTab) => _tabController.animateTo(selectedTab.index),
    );

    return TabBar(
      controller: _tabController,
      onTap: _selectTab,
      tabs: [for (final tab in AnalysisTab.values) _buildTab(tab)],
    );
  }

  /// The icon and the name of a tab, side by side.
  Widget _buildTab(AnalysisTab tab) {
    final (icon, label) = switch (tab) {
      AnalysisTab.budget => (Icons.pie_chart_outline, 'Budget'),
      AnalysisTab.wealth => (Icons.savings_outlined, 'Patrimoine'),
    };

    return Tab(
      height: _tabHeight,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(icon, size: 20), const SizedBox(width: 8), Text(label)],
      ),
    );
  }
}
