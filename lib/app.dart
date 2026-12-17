// ignore: deprecated_member_use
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
import 'features/export/export_cubit.dart';
import 'features/export/export_screen.dart';
import 'features/insights/insights_cubit.dart';
import 'features/insights/insights_screen.dart';
import 'features/log_activity/log_activity_cubit.dart';
import 'features/log_activity/log_activity_sheet.dart';
import 'features/log_pain/log_pain_cubit.dart';
import 'features/log_pain/log_pain_sheet.dart';
import 'features/log_symptoms/log_symptoms_cubit.dart';
import 'features/log_symptoms/log_symptoms_sheet.dart';
import 'features/settings/settings_cubit.dart';
import 'features/settings/settings_screen.dart';
import 'features/today/today_bloc.dart';
import 'features/today/today_event.dart';
import 'features/today/today_screen.dart';
import 'features/trends/trends_bloc.dart';
import 'features/trends/trends_screen.dart';
import 'core/formatters.dart';
import 'models/enums.dart';
import 'models/user_profile.dart';
import 'repositories/auth_repository.dart';
import 'repositories/entries_repository.dart';
import 'repositories/notifications_repository.dart';
import 'repositories/pdf_repository.dart';
import 'repositories/user_repository.dart';

class RecoveryTrackerApp extends StatelessWidget {
  const RecoveryTrackerApp({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthBloc(auth: getIt<AuthRepository>(), users: getIt<UserRepository>()),
      child: MaterialApp(
        title: 'Recovery Tracker',
        debugShowCheckedModeBanner: false,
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
            create: (_) => SetupCubit(
              users: getIt<UserRepository>(),
              uid: uid,
              notifications: getIt<NotificationsRepository>(),
            ),
            child: const SetupScreen(),
          ),
        AuthAuthenticated(profile: final p) => _NotificationScheduler(
            profile: p, uid: p.uid, child: _Shell(profile: p),
          ),
      },
    );
  }
}

class _Shell extends StatefulWidget {
  final UserProfile profile;
  const _Shell({required this.profile});
  @override
  State<_Shell> createState() => _ShellState();
}

class _ShellState extends State<_Shell> {
  int _index = 0;

  void _openSheet(BuildContext context, Widget Function(BuildContext) builder) {
    final today = context.read<TodayBloc>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: builder,
    ).whenComplete(() => today.add(const TodayRefresh()));
  }

  void _openSettings(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => BlocProvider(
      create: (_) => SettingsCubit(
        profile: widget.profile,
        users: getIt<UserRepository>(),
        entries: getIt<EntriesRepository>(),
        auth: getIt<AuthRepository>(),
        notifications: getIt<NotificationsRepository>(),
      ),
      child: const SettingsScreen(),
    )));
  }

  @override
  Widget build(BuildContext context) {
    final uid = widget.profile.uid;
    final pages = [
      MultiBlocProvider(providers: [
        BlocProvider(create: (_) => TodayBloc(uid: uid, users: getIt<UserRepository>(), entries: getIt<EntriesRepository>())),
      ], child: Builder(builder: (context) => TodayScreen(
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
        onOpenSettings: () => _openSettings(context),
        onOpenInsights: () => setState(() => _index = 2),
      ))),
      BlocProvider(
        create: (_) => TrendsBloc(uid: uid, entries: getIt<EntriesRepository>()),
        child: const TrendsScreen(),
      ),
      BlocProvider(
        create: (_) => InsightsCubit(uid: uid, entries: getIt<EntriesRepository>()),
        child: const InsightsScreen(),
      ),
      BlocProvider(
        create: (_) => ExportCubit(
          uid: uid, users: getIt<UserRepository>(),
          entries: getIt<EntriesRepository>(), pdf: getIt<PdfRepository>(),
        ),
        child: const ExportScreen(),
      ),
    ];
    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.today_outlined), selectedIcon: Icon(Icons.today), label: 'Today'),
          NavigationDestination(icon: Icon(Icons.show_chart), label: 'Trends'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), selectedIcon: Icon(Icons.auto_awesome), label: 'Insights'),
          NavigationDestination(icon: Icon(Icons.picture_as_pdf_outlined), selectedIcon: Icon(Icons.picture_as_pdf), label: 'Export'),
        ],
      ),
    );
  }
}

class _NotificationScheduler extends StatefulWidget {
  final UserProfile profile;
  final String uid;
  final Widget child;
  const _NotificationScheduler({required this.profile, required this.uid, required this.child});

  @override
  State<_NotificationScheduler> createState() => _NotificationSchedulerState();
}

class _NotificationSchedulerState extends State<_NotificationScheduler> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _reschedule();
  }
  @override
  void dispose() { WidgetsBinding.instance.removeObserver(this); super.dispose(); }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _reschedule();
  }

  Future<void> _reschedule() async {
    final notif = getIt<NotificationsRepository>();
    if (!widget.profile.notificationsEnabled) { await notif.cancelAll(); return; }
    final entries = getIt<EntriesRepository>();
    final today = localDateString(DateTime.now());
    final am = await entries.getCheckIn(widget.uid, today, CheckInPeriod.am);
    final pm = await entries.getCheckIn(widget.uid, today, CheckInPeriod.pm);
    await notif.scheduleDailyCheckIns(
      amTime: widget.profile.amCheckinTime,
      pmTime: widget.profile.pmCheckinTime,
      timezone: widget.profile.timezone,
      amDoneToday: am.valueOrNull != null,
      pmDoneToday: pm.valueOrNull != null,
    );
  }

  @override Widget build(BuildContext context) => widget.child;
}
