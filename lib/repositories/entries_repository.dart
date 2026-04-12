import 'package:cloud_firestore/cloud_firestore.dart';

import '../core/failures.dart';
import '../core/result.dart';
import '../models/activity_entry.dart';
import '../models/check_in.dart';
import '../models/enums.dart';
import '../models/pain_entry.dart';
import '../models/symptom_log.dart';

class EntriesRepository {
  EntriesRepository({required FirebaseFirestore firestore}) : _fs = firestore;
  final FirebaseFirestore _fs;

  CollectionReference<Map<String, dynamic>> _pain(String uid)     => _fs.collection('users/$uid/painEntries');
  CollectionReference<Map<String, dynamic>> _symptoms(String uid) => _fs.collection('users/$uid/symptomLogs');
  CollectionReference<Map<String, dynamic>> _checkIns(String uid) => _fs.collection('users/$uid/checkIns');
  CollectionReference<Map<String, dynamic>> _activities(String uid)=> _fs.collection('users/$uid/activities');

  Future<Result<String, Failure>> addPain(String uid, PainEntry e) async {
    try {
      final doc = await _pain(uid).add(e.toJson());
      return Ok(doc.id);
    } on FirebaseException catch (ex) { return Err(_map(ex)); }
  }

  Future<Result<String, Failure>> correctPain(String uid, String originalId, PainEntry replacement) async =>
      addPain(uid, replacement.copyWith(correctsEntryId: originalId));

  Future<Result<List<PainEntry>, Failure>> listPainSince(String uid, DateTime since) async {
    try {
      final snap = await _pain(uid)
          .where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(since))
          .orderBy('timestamp')
          .get();
      return Ok(snap.docs.map((d) => PainEntry.fromJson(d.data()).copyWith(id: d.id)).toList());
    } on FirebaseException catch (ex) { return Err(_map(ex)); }
  }

  Future<Result<String, Failure>> addSymptomLog(String uid, SymptomLog s) async {
    try {
      final doc = await _symptoms(uid).add(s.toJson());
      return Ok(doc.id);
    } on FirebaseException catch (ex) { return Err(_map(ex)); }
  }

  Future<Result<List<SymptomLog>, Failure>> listSymptomsSince(String uid, DateTime since) async {
    try {
      final snap = await _symptoms(uid)
          .where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(since))
          .orderBy('timestamp')
          .get();
      return Ok(snap.docs.map((d) => SymptomLog.fromJson(d.data()).copyWith(id: d.id)).toList());
    } on FirebaseException catch (ex) { return Err(_map(ex)); }
  }

  Future<Result<void, Failure>> addCheckIn(String uid, CheckIn c) async {
    try {
      final id = CheckIn.buildDocId(c.dateLocal, c.period);
      await _checkIns(uid).doc(id).set(c.toJson());
      return const Ok(null);
    } on FirebaseException catch (ex) { return Err(_map(ex)); }
  }

  Future<Result<CheckIn?, Failure>> getCheckIn(String uid, String dateLocal, CheckInPeriod period) async {
    try {
      final id = CheckIn.buildDocId(dateLocal, period);
      final snap = await _checkIns(uid).doc(id).get();
      if (!snap.exists) return const Ok(null);
      return Ok(CheckIn.fromJson(snap.data()!).copyWith(id: id));
    } on FirebaseException catch (ex) { return Err(_map(ex)); }
  }

  Future<Result<List<CheckIn>, Failure>> listCheckInsSince(String uid, DateTime since) async {
    try {
      final snap = await _checkIns(uid)
          .where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(since))
          .orderBy('timestamp')
          .get();
      return Ok(snap.docs.map((d) => CheckIn.fromJson(d.data()).copyWith(id: d.id)).toList());
    } on FirebaseException catch (ex) { return Err(_map(ex)); }
  }

  Future<Result<String, Failure>> addActivity(String uid, ActivityEntry a) async {
    try {
      final doc = await _activities(uid).add(a.toJson());
      return Ok(doc.id);
    } on FirebaseException catch (ex) { return Err(_map(ex)); }
  }

  Future<Result<List<ActivityEntry>, Failure>> listActivitiesSince(String uid, DateTime since) async {
    try {
      final snap = await _activities(uid)
          .where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(since))
          .orderBy('timestamp')
          .get();
      return Ok(snap.docs.map((d) => ActivityEntry.fromJson(d.data()).copyWith(id: d.id)).toList());
    } on FirebaseException catch (ex) { return Err(_map(ex)); }
  }
}

Failure _map(FirebaseException e) {
  switch (e.code) {
    case 'permission-denied': return PermissionDeniedFailure(e.message ?? e.code);
    case 'unavailable':       return NetworkFailure(e.message ?? e.code);
    case 'not-found':         return NotFoundFailure(e.message ?? e.code);
    default:                  return UnknownFailure(e.message ?? e.code);
  }
}
