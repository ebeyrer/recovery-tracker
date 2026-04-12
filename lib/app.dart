import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di.dart';
import 'core/theme.dart';
import 'features/auth/auth_bloc.dart';
import 'features/auth/auth_state.dart';
import 'features/auth/setup_cubit.dart';
import 'features/auth/setup_screen.dart';
import 'features/auth/signin_screen.dart';
import 'features/check_in/am_checkin_sheet.dart';
import 'features/check_in/check_in_cubit.dart';
import 'features/check_in/pm_checkin_sheet.dart';
import 'features/log_activity/log_activity_cubit.dart';
import 'features/log_activity/log_activity_sheet.dart';
import 'features/log_pain/log_pain_cubit.dart';
import 'features/log_pain/log_pain_sheet.dart';
import 'features/log_symptoms/log_symptoms_cubit.dart';
import 'features/log_symptoms/log_symptoms_sheet.dart';
import 'features/today/today_bloc.dart';
import 'features/today/today_event.dart';
import 'features/today/today_screen.dart';
import 'models/enums.dart';
import 'repositories/auth_repository.dart';
import 'repositories/entries_repository.dart';
import 'repositories/user_repository.dart';

class RecoveryTrackerApp extends StatelessWidget {
  const RecoveryTrackerApp({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthBloc(auth: getIt<AuthRepository>(), users: getIt<UserRepository>()),
      child: MaterialApp(
        title: 'Recovery Tracker',
        theme: buildTheme(),
        home: const _AuthGate(),
      ),
    );
  }
}

class _AuthGate extends StatelessWidget {
  const _AuthGate();
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) => switch (state) {
        AuthInitial() || AuthLoading()  => const Scaffold(body: Center(child: CircularProgressIndicator())),
        AuthUnauthenticated()           => const SignInScreen(),
        AuthNeedsSetup(uid: final uid)  => BlocProvider(
            create: (_) => SetupCubit(users: getIt<UserRepository>(), uid: uid),
            child: const SetupScreen(),
          ),
        AuthAuthenticated(profile: final p) => _Shell(uid: p.uid),
      },
    );
  }
}

class _Shell extends StatelessWidget {
  final String uid;
  const _Shell({required this.uid});

  void _openSheet(BuildContext context, Widget Function(BuildContext) builder) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: builder,
    ).whenComplete(() {
      context.read<TodayBloc>().add(const TodayRefresh());
    });
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => TodayBloc(
      uid: uid, users: getIt<UserRepository>(), entries: getIt<EntriesRepository>(),
    ),
    child: Builder(builder: (context) => TodayScreen(
      onStartCheckin: (period) => _openSheet(context, (_) => BlocProvider(
        create: (_) => CheckInCubit(uid: uid, entries: getIt<EntriesRepository>(), period: period),
        child: period == CheckInPeriod.am ? const AmCheckinSheet() : const PmCheckinSheet(),
      )),
      onLogPain: () => _openSheet(context, (_) => BlocProvider(
        create: (_) => LogPainCubit(uid: uid, entries: getIt<EntriesRepository>()),
        child: const LogPainSheet(),
      )),
      onLogSymptoms: () => _openSheet(context, (_) => BlocProvider(
        create: (_) => LogSymptomsCubit(uid: uid, entries: getIt<EntriesRepository>()),
        child: const LogSymptomsSheet(),
      )),
      onLogActivity: () => _openSheet(context, (_) => BlocProvider(
        create: (_) => LogActivityCubit(uid: uid, entries: getIt<EntriesRepository>()),
        child: const LogActivitySheet(),
      )),
    )),
  );
}
