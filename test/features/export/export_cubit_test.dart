import 'dart:typed_data';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/features/export/export_cubit.dart';
import 'package:recovery_tracker/features/export/export_state.dart';
import 'package:recovery_tracker/models/user_profile.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';
import 'package:recovery_tracker/repositories/pdf_repository.dart';
import 'package:recovery_tracker/repositories/user_repository.dart';

class _MockEntries extends Mock implements EntriesRepository {}
class _MockUsers extends Mock implements UserRepository {}
class _MockPdf extends Mock implements PdfRepository {}

class _FakeUserProfile extends Fake implements UserProfile {
  @override
  final String uid = 'u';
  @override
  final String displayName = 'E';
  @override
  final DateTime injuryStartDate = DateTime(2026, 4, 1);
  @override
  final String timezone = 'UTC';
  @override
  final String amCheckinTime = '08:00';
  @override
  final String pmCheckinTime = '21:00';
  @override
  final bool notificationsEnabled = true;
  @override
  final DateTime createdAt = DateTime(2026, 4, 11);
}

void main() {
  late _MockEntries entries;
  late _MockUsers users;
  late _MockPdf pdf;

  setUpAll(() {
    registerFallbackValue(DateTime.now());
    registerFallbackValue(const PdfSections());
    registerFallbackValue(_FakeUserProfile());
  });

  setUp(() {
    entries = _MockEntries();
    users = _MockUsers();
    pdf = _MockPdf();
    when(() => entries.listPainSince(any(), any())).thenAnswer((_) async => const Ok([]));
    when(() => entries.listSymptomsSince(any(), any())).thenAnswer((_) async => const Ok([]));
    when(() => entries.listCheckInsSince(any(), any())).thenAnswer((_) async => const Ok([]));
    when(() => entries.listActivitiesSince(any(), any())).thenAnswer((_) async => const Ok([]));
  });

  blocTest<ExportCubit, ExportState>(
    'generate fetches data and produces bytes',
    build: () {
      final p = UserProfile(uid: 'u', displayName: 'E', injuryStartDate: DateTime(2026,4,1),
        timezone: 'UTC', amCheckinTime: '08:00', pmCheckinTime: '21:00',
        notificationsEnabled: true, createdAt: DateTime(2026,4,11));
      when(() => users.getProfile('u1')).thenAnswer((_) async => Ok(p));
      when(() => pdf.build(
        profile: any(named: 'profile'),
        from: any(named: 'from'),
        to: any(named: 'to'),
        pain: any(named: 'pain'),
        symptoms: any(named: 'symptoms'),
        checkIns: any(named: 'checkIns'),
        activities: any(named: 'activities'),
        sections: any(named: 'sections'),
      )).thenAnswer((_) async => Uint8List.fromList([1, 2, 3, 4, 5]));
      return ExportCubit(uid: 'u1', users: users, entries: entries, pdf: pdf);
    },
    act: (c) async { await c.generate(); },
    skip: 1,
    expect: () => [
      isA<ExportState>().having((s) => s.bytes?.length, 'bytes', 5),
    ],
  );
}
