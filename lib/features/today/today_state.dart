import 'package:equatable/equatable.dart';
import '../../models/enums.dart';
import '../../models/user_profile.dart';

sealed class TodayState extends Equatable {
  const TodayState();
  @override List<Object?> get props => const [];
}
class TodayLoading extends TodayState { const TodayLoading(); }
class TodayError extends TodayState {
  final String message;
  const TodayError(this.message);
  @override List<Object?> get props => [message];
}
class TodayLoaded extends TodayState {
  final UserProfile profile;
  final int dayOfRecovery;
  final bool amDone;
  final bool pmDone;
  final CheckInPeriod? heroPeriod;
  const TodayLoaded({
    required this.profile, required this.dayOfRecovery,
    required this.amDone, required this.pmDone, required this.heroPeriod,
  });
  @override List<Object?> get props => [profile, dayOfRecovery, amDone, pmDone, heroPeriod];
}
