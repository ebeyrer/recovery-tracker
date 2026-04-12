import 'package:equatable/equatable.dart';

sealed class TodayEvent extends Equatable {
  const TodayEvent();
  @override List<Object?> get props => const [];
}
class TodayRefresh extends TodayEvent { const TodayRefresh(); }
