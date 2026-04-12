import 'package:equatable/equatable.dart';

enum TrendsRange {
  last14(14), last30(30), last90(90);
  final int days;
  const TrendsRange(this.days);
}

sealed class TrendsEvent extends Equatable {
  const TrendsEvent();
  @override List<Object?> get props => const [];
}
class TrendsLoad extends TrendsEvent {
  final TrendsRange range;
  const TrendsLoad(this.range);
  @override List<Object?> get props => [range];
}
class TrendsChangeRange extends TrendsEvent {
  final TrendsRange range;
  const TrendsChangeRange(this.range);
  @override List<Object?> get props => [range];
}
