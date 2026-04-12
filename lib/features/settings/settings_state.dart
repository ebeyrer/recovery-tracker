import 'package:equatable/equatable.dart';

import '../../models/user_profile.dart';

class SettingsState extends Equatable {
  final UserProfile profile;
  final bool busy;
  final String? errorMessage;
  const SettingsState({required this.profile, this.busy = false, this.errorMessage});

  SettingsState copyWith({UserProfile? profile, bool? busy, String? errorMessage}) =>
    SettingsState(profile: profile ?? this.profile, busy: busy ?? this.busy, errorMessage: errorMessage);

  @override List<Object?> get props => [profile, busy, errorMessage];
}
