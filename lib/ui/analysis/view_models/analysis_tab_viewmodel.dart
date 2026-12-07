import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The tabs of the analysis screen.
enum AnalysisTab {
  /// The expenses and the incomes of a month, by category.
  budget,

  /// The patrimony, rebuilt from the whole history of the operations.
  wealth,
}

/// The tab of the analysis screen chosen by the user: the budget at first.
final analysisTabProvider = NotifierProvider<AnalysisTabViewModel, AnalysisTab>(
  AnalysisTabViewModel.new,
);

/// ViewModel of the tabs of the analysis screen: the tab chosen stays chosen when the user comes back to the screen.
class AnalysisTabViewModel extends Notifier<AnalysisTab> {
  @override
  AnalysisTab build() => AnalysisTab.budget;

  void select(AnalysisTab tab) {
    state = tab;
  }
}
