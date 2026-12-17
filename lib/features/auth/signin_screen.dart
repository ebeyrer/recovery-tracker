// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              final loading = state is AuthLoading;
              final error = state is AuthUnauthenticated ? state.errorMessage : null;
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Recovery Tracker', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('Track your recovery, day by day',
                    style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                  const Spacer(),
                  if (error != null) Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(error, style: const TextStyle(color: Colors.red)),
                  ),
                  FilledButton(
                    onPressed: loading ? null : () => context.read<AuthBloc>().add(const SignInPressed()),
                    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
                    child: loading
                      ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Text('Sign in with Apple'),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
