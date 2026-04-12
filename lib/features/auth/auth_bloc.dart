import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/result.dart';
import '../../repositories/auth_repository.dart';
import '../../repositories/user_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({required AuthRepository auth, required UserRepository users})
      : _auth = auth, _users = users, super(const AuthState.initial()) {
    on<UidChanged>(_onUidChanged);
    on<SignInPressed>(_onSignInPressed);
    on<SignOutPressed>(_onSignOutPressed);
    on<SetupCompleted>(_onSetupCompleted);
    _sub = _auth.watchUid().listen((uid) => add(UidChanged(uid)));
  }
  final AuthRepository _auth;
  final UserRepository _users;
  late final StreamSubscription<String?> _sub;

  Future<void> _onUidChanged(UidChanged e, Emitter<AuthState> emit) async {
    if (e.uid == null) {
      emit(const AuthState.unauthenticated());
      return;
    }
    emit(const AuthState.loading());
    final res = await _users.getProfile(e.uid!);
    final profile = res.valueOrNull;
    if (profile == null) {
      emit(AuthState.needsSetup(uid: e.uid!));
    } else {
      emit(AuthState.authenticated(profile: profile));
    }
  }

  Future<void> _onSignInPressed(SignInPressed e, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
    final res = await _auth.signInWithApple();
    if (res is Err) emit(AuthState.unauthenticated(errorMessage: res.failureOrNull!.message));
  }

  Future<void> _onSignOutPressed(SignOutPressed e, Emitter<AuthState> emit) async {
    await _auth.signOut();
  }

  Future<void> _onSetupCompleted(SetupCompleted e, Emitter<AuthState> emit) async {
    add(UidChanged(e.uid));
  }

  @override
  Future<void> close() async { await _sub.cancel(); return super.close(); }
}
