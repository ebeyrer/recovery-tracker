import 'package:equatable/equatable.dart';

import 'weekly_insights.dart';

sealed class InsightsState extends Equatable {
  const InsightsState();
  @override List<Object?> get props => const [];
}
class InsightsLoading extends InsightsState { const InsightsLoading(); }
class InsightsError extends InsightsState {
  final String message;
  const InsightsError(this.message);
  @override List<Object?> get props => [message];
}
class InsightsLoaded extends InsightsState {
  final WeeklyInsights insights;
  const InsightsLoaded(this.insights);
  @override List<Object?> get props => [insights];
}
