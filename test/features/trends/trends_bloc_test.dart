import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/features/trends/trends_bloc.dart';
import 'package:recovery_tracker/features/trends/trends_event.dart';
import 'package:recovery_tracker/features/trends/trends_state.dart';
import 'package:recovery_tracker/models/activity_entry.dart';
import 'package:recovery_tracker/models/check_in.dart';
import 'package:recovery_tracker/models/pain_entry.dart';
import 'package:recovery_tracker/models/symptom_log.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';

class _MockEntries extends Mock implements EntriesRepository {}

void main() {
  late _MockEntries entries;
  setUp(() {
    entries = _MockEntries();
    when(() => entries.listPainSince(any(), any())).thenAnswer((_) async => const Ok(<PainEntry>[]));
    when(() => entries.listSymptomsSince(any(), any())).thenAnswer((_) async => const Ok(<SymptomLog>[]));
    when(() => entries.listCheckInsSince(any(), any())).thenAnswer((_) async => const Ok(<CheckIn>[]));
    when(() => entries.listActivitiesSince(any(), any())).thenAnswer((_) async => const Ok(<ActivityEntry>[]));
  });

  blocTest<TrendsBloc, TrendsState>(
    'Load fetches all four collections and emits loaded',
    build: () => TrendsBloc(uid: 'u1', entries: entries),
    act: (b) => b.add(const TrendsLoad(TrendsRange.last30)),
    skip: 1,
    expect: () => [
      isA<TrendsLoaded>().having((s) => s.range, 'range', TrendsRange.last30),
    ],
  );

  blocTest<TrendsBloc, TrendsState>(
    'ChangeRange triggers re-fetch',
    build: () => TrendsBloc(uid: 'u1', entries: entries),
    act: (b) async {
      b.add(const TrendsLoad(TrendsRange.last14));
      await Future.delayed(const Duration(milliseconds: 50));
      b.add(const TrendsChangeRange(TrendsRange.last90));
    },
    verify: (_) {
      verify(() => entries.listPainSince('u1', any())).called(2);
    },
  );
}
