import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/failures.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/features/insights/insights_cubit.dart';
import 'package:recovery_tracker/features/insights/insights_state.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/models/pain_entry.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';

class _MockEntries extends Mock implements EntriesRepository {}

void main() {
  late _MockEntries entries;
  final now = DateTime(2026, 12, 15, 9);

  setUpAll(() => registerFallbackValue(DateTime(2026)));
  setUp(() {
    entries = _MockEntries();
    when(() => entries.listSymptomsSince(any(), any())).thenAnswer((_) async => const Ok([]));
    when(() => entries.listCheckInsSince(any(), any())).thenAnswer((_) async => const Ok([]));
    when(() => entries.listActivitiesSince(any(), any())).thenAnswer((_) async => const Ok([]));
  });

  blocTest<InsightsCubit, InsightsState>(
    'load emits insights computed from the last 28 days',
    build: () {
      when(() => entries.listPainSince(any(), any())).thenAnswer((_) async => Ok([
        for (int i = 0; i < 5; i++) PainEntry(
          timestamp: now.subtract(Duration(days: i)), score: 4,
          locations: const [PainLocation.neck], quality: PainQuality.dull),
      ]));
      return InsightsCubit(uid: 'u1', entries: entries, clock: () => now);
    },
    act: (c) => c.load(),
    expect: () => [
      const InsightsLoading(),
      isA<InsightsLoaded>().having((s) => s.insights.pain.thisWeek, 'avg pain', 4),
    ],
    verify: (_) => verify(() => entries.listPainSince('u1', DateTime(2026, 11, 18).toUtc())).called(1),
  );

  blocTest<InsightsCubit, InsightsState>(
    'load emits error when a repository call fails',
    build: () {
      when(() => entries.listPainSince(any(), any()))
          .thenAnswer((_) async => const Err(NetworkFailure('offline')));
      return InsightsCubit(uid: 'u1', entries: entries, clock: () => now);
    },
    act: (c) => c.load(),
    expect: () => [const InsightsLoading(), const InsightsError('offline')],
  );
}
