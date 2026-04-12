import 'package:equatable/equatable.dart';
import '../../models/user_profile.dart';

sealed class AuthState extends Equatable {
  const AuthState();
  const factory AuthState.initial() = AuthInitial;
  const factory AuthState.loading() = AuthLoading;
  const factory AuthState.unauthenticated({String? errorMessage}) = AuthUnauthenticated;
  const factory AuthState.needsSetup({required String uid}) = AuthNeedsSetup;
  const factory AuthState.authenticated({required UserProfile profile}) = AuthAuthenticated;

  @override List<Object?> get props => const [];
}

class AuthInitial extends AuthState { const AuthInitial(); }
class AuthLoading extends AuthState { const AuthLoading(); }
class AuthUnauthenticated extends AuthState {
  final String? errorMessage;
  const AuthUnauthenticated({this.errorMessage});
  @override List<Object?> get props => [errorMessage];
}
class AuthNeedsSetup extends AuthState {
  final String uid;
  const AuthNeedsSetup({required this.uid});
  @override List<Object?> get props => [uid];
}
class AuthAuthenticated extends AuthState {
  final UserProfile profile;
  const AuthAuthenticated({required this.profile});
  @override List<Object?> get props => [profile];
}
