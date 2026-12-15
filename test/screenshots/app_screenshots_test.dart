// Renders the real app shell with seeded demo data and writes PNG
// screenshots. Skipped unless an output directory is passed:
//
//   flutter test test/screenshots \
//     --dart-define=SCREENSHOT_DIR=/abs/path --dart-define=SCREENSHOT_PREFIX=after
//
// Real Roboto + Material Icons fonts are loaded from the Flutter SDK so the
// output looks like the app instead of the test-only Ahem glyphs.
import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recovery_tracker/app.dart';
import 'package:recovery_tracker/core/di.dart';
import 'package:recovery_tracker/core/result.dart';
import 'package:recovery_tracker/models/enums.dart';
import 'package:recovery_tracker/repositories/auth_repository.dart';
import 'package:recovery_tracker/repositories/entries_repository.dart';
import 'package:recovery_tracker/repositories/notifications_repository.dart';
import 'package:recovery_tracker/repositories/pdf_repository.dart';
import 'package:recovery_tracker/repositories/user_repository.dart';

import 'demo_data.dart';

const _outDir = String.fromEnvironment('SCREENSHOT_DIR');
const _prefix = String.fromEnvironment('SCREENSHOT_PREFIX', defaultValue: 'shot');
const _views = String.fromEnvironment('SCREENSHOT_VIEWS', defaultValue: 'Today,Trends,Export');
/// Views that also get a second shot scrolled further down the page.
const _scrollViews = String.fromEnvironment('SCREENSHOT_SCROLL_VIEWS');

class _Auth extends Mock implements AuthRepository {}
class _Users extends Mock implements UserRepository {}
class _Entries extends Mock implements EntriesRepository {}
class _Notif extends Mock implements NotificationsRepository {}
class _Pdf extends Mock implements PdfRepository {}

Future<void> _loadFonts() async {
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root == null) return;
  final dir = '$root/bin/cache/artifacts/material_fonts';
  Future<ByteData> read(String f) async =>
      ByteData.view(Uint8List.fromList(await File('$dir/$f').readAsBytes()).buffer);
  final roboto = FontLoader('Roboto');
  for (final f in ['Roboto-Regular.ttf', 'Roboto-Medium.ttf', 'Roboto-Bold.ttf', 'Roboto-Light.ttf']) {
    roboto.addFont(read(f));
  }
  await roboto.load();
  final icons = FontLoader('MaterialIcons')..addFont(read('MaterialIcons-Regular.otf'));
  await icons.load();
}

Future<void> _registerFakes(DemoData demo) async {
  await getIt.reset();
  final auth = _Auth();
  final users = _Users();
  final entries = _Entries();
  final notif = _Notif();
  when(() => auth.watchUid()).thenAnswer((_) => Stream.value('demo'));
  when(() => users.getProfile(any())).thenAnswer((_) async => Ok(demo.profile));
  when(() => entries.getCheckIn(any(), any(), any())).thenAnswer((inv) async {
    final date = inv.positionalArguments[1] as String;
    final period = inv.positionalArguments[2] as CheckInPeriod;
    final match = demo.checkIns.where((c) => c.dateLocal == date && c.period == period);
    return Ok(match.isEmpty ? null : match.first);
  });
  DateTime since(Invocation inv) => (inv.positionalArguments[1] as DateTime);
  when(() => entries.listPainSince(any(), any())).thenAnswer((inv) async =>
      Ok(demo.pain.where((e) => !e.timestamp.isBefore(since(inv))).toList()));
  when(() => entries.listSymptomsSince(any(), any())).thenAnswer((inv) async =>
      Ok(demo.symptoms.where((e) => !e.timestamp.isBefore(since(inv))).toList()));
  when(() => entries.listCheckInsSince(any(), any())).thenAnswer((inv) async =>
      Ok(demo.checkIns.where((e) => !e.timestamp.isBefore(since(inv))).toList()));
  when(() => entries.listActivitiesSince(any(), any())).thenAnswer((inv) async =>
      Ok(demo.activities.where((e) => !e.timestamp.isBefore(since(inv))).toList()));
  when(() => notif.scheduleDailyCheckIns(
      amTime: any(named: 'amTime'), pmTime: any(named: 'pmTime'), timezone: any(named: 'timezone')))
      .thenAnswer((_) async {});
  when(() => notif.cancelAll()).thenAnswer((_) async {});
  when(() => notif.cancelTodayAm()).thenAnswer((_) async {});
  when(() => notif.cancelTodayPm()).thenAnswer((_) async {});

  getIt
    ..registerSingleton<AuthRepository>(auth)
    ..registerSingleton<UserRepository>(users)
    ..registerSingleton<EntriesRepository>(entries)
    ..registerSingleton<NotificationsRepository>(notif)
    ..registerSingleton<PdfRepository>(_Pdf());
}

Future<void> _capture(WidgetTester tester, GlobalKey key, String name, double dpr) async {
  await tester.runAsync(() async {
    final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: dpr);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('$_outDir/$_prefix-$name.png');
    await file.create(recursive: true);
    await file.writeAsBytes(bytes!.buffer.asUint8List());
  });
}

Future<void> _settle(WidgetTester tester) async {
  for (int i = 0; i < 30; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  final skip = _outDir.isEmpty;

  setUpAll(() async {
    registerFallbackValue(CheckInPeriod.am);
    registerFallbackValue(DateTime(2026));
    if (!skip) await _loadFonts();
  });

  for (final (suffix, size, dpr) in [
    ('', const Size(1440, 900), 1.0),
    ('-mobile', const Size(390, 844), 2.0),
  ]) {
    testWidgets('screenshots$suffix', skip: skip, (tester) async {
      tester.view.physicalSize = size * dpr;
      tester.view.devicePixelRatio = dpr;
      addTearDown(tester.view.reset);
      await tester.runAsync(() => _registerFakes(DemoData()));

      final key = GlobalKey();
      await tester.pumpWidget(RepaintBoundary(key: key, child: const RecoveryTrackerApp()));
      await _settle(tester);

      for (final label in _views.split(',')) {
        final dest = find.descendant(of: find.byType(NavigationBar), matching: find.text(label));
        await tester.tap(dest);
        await _settle(tester);
        await _capture(tester, key, '${label.toLowerCase()}$suffix', dpr);
        if (_scrollViews.split(',').contains(label)) {
          final scrollable = find.byType(Scrollable).hitTestable().first;
          await tester.drag(scrollable, Offset(0, -size.height * 0.6));
          await _settle(tester);
          await _capture(tester, key, '${label.toLowerCase()}-scrolled$suffix', dpr);
        }
      }
    });
  }
}
