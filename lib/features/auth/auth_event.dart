import 'package:equatable/equatable.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();
  @override List<Object?> get props => const [];
}
class UidChanged extends AuthEvent {
  final String? uid;
  const UidChanged(this.uid);
  @override List<Object?> get props => [uid];
}
class SignInPressed extends AuthEvent { const SignInPressed(); }
class SignOutPressed extends AuthEvent { const SignOutPressed(); }
class SetupCompleted extends AuthEvent {
  final String uid;
  const SetupCompleted(this.uid);
  @override List<Object?> get props => [uid];
}
