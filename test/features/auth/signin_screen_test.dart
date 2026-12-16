// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/features/auth/auth_bloc.dart';
import 'package:recovery_tracker/features/auth/auth_event.dart';
import 'package:recovery_tracker/features/auth/auth_state.dart';
import 'package:recovery_tracker/features/auth/signin_screen.dart';

class _MockAuthBloc extends MockBloc<AuthEvent, AuthState> implements AuthBloc {}

void main() {
  setUpAll(() => registerFallbackValue(const SignInPressed()));

  testWidgets('shows sign in button and dispatches on tap', (tester) async {
    final bloc = _MockAuthBloc();
    whenListen(bloc, const Stream<AuthState>.empty(), initialState: const AuthState.unauthenticated());

    await tester.pumpWidget(MaterialApp(home: BlocProvider<AuthBloc>.value(value: bloc, child: const SignInScreen())));
    expect(find.text('Sign in with Apple'), findsOneWidget);
    await tester.tap(find.text('Sign in with Apple'));
    verify(() => bloc.add(const SignInPressed())).called(1);
  });

  testWidgets('shows error message when present', (tester) async {
    final bloc = _MockAuthBloc();
    whenListen(bloc, const Stream<AuthState>.empty(),
      initialState: const AuthState.unauthenticated(errorMessage: 'oops'));
    await tester.pumpWidget(MaterialApp(home: BlocProvider<AuthBloc>.value(value: bloc, child: const SignInScreen())));
    expect(find.text('oops'), findsOneWidget);
  });
}
