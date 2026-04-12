import 'package:cloud_firestore/cloud_firestore.dart';

import '../core/failures.dart';
import '../core/result.dart';
import '../models/user_profile.dart';

class UserRepository {
  UserRepository({required FirebaseFirestore firestore}) : _fs = firestore;
  final FirebaseFirestore _fs;

  DocumentReference<Map<String, dynamic>> _doc(String uid) => _fs.collection('users').doc(uid);

  Future<Result<void, Failure>> createProfile(UserProfile p) async {
    try {
      await _doc(p.uid).set(p.toJson());
      return const Ok(null);
    } on FirebaseException catch (e) {
      return Err(_mapFirestoreError(e));
    }
  }

  Future<Result<UserProfile?, Failure>> getProfile(String uid) async {
    try {
      final snap = await _doc(uid).get();
      if (!snap.exists) return const Ok(null);
      return Ok(UserProfile.fromJson(snap.data()!).copyWith(uid: uid));
    } on FirebaseException catch (e) {
      return Err(_mapFirestoreError(e));
    }
  }

  Future<Result<void, Failure>> updateProfile(String uid, Map<String, dynamic> patch) async {
    try {
      await _doc(uid).update(patch);
      return const Ok(null);
    } on FirebaseException catch (e) {
      return Err(_mapFirestoreError(e));
    }
  }

  Stream<UserProfile?> watchProfile(String uid) => _doc(uid).snapshots().map((s) =>
      s.exists ? UserProfile.fromJson(s.data()!).copyWith(uid: uid) : null);

  Future<Result<void, Failure>> deleteProfile(String uid) async {
    try {
      await _doc(uid).delete();
      return const Ok(null);
    } on FirebaseException catch (e) {
      return Err(_mapFirestoreError(e));
    }
  }
}

Failure _mapFirestoreError(FirebaseException e) {
  switch (e.code) {
    case 'permission-denied': return PermissionDeniedFailure(e.message ?? e.code);
    case 'unavailable':       return NetworkFailure(e.message ?? e.code);
    case 'not-found':         return NotFoundFailure(e.message ?? e.code);
    default:                  return UnknownFailure(e.message ?? e.code);
  }
}
