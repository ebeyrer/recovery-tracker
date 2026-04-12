import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart' as apple_pkg;

import '../core/failures.dart';
import '../core/result.dart';

class AppleCredential {
  final String idToken;
  final String rawNonce;
  const AppleCredential({required this.idToken, required this.rawNonce});
}

class AppleSignInCancelled implements Exception { const AppleSignInCancelled(); }

abstract class AppleSignInPort {
  Future<AppleCredential> requestCredential();
}

class RealAppleSignInPort implements AppleSignInPort {
  @override
  Future<AppleCredential> requestCredential() async {
    final nonce = _randomNonce();
    final c = await apple_pkg.SignInWithApple.getAppleIDCredential(
      scopes: const [apple_pkg.AppleIDAuthorizationScopes.email, apple_pkg.AppleIDAuthorizationScopes.fullName],
      nonce: _sha256(nonce),
    );
    return AppleCredential(idToken: c.identityToken!, rawNonce: nonce);
  }
}

String _randomNonce() {
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._';
  final r = Random.secure();
  return List.generate(32, (_) => chars[r.nextInt(chars.length)]).join();
}

String _sha256(String input) =>
    sha256.convert(utf8.encode(input)).toString();

class AuthRepository {
  AuthRepository({required FirebaseAuth auth, required AppleSignInPort apple})
      : _auth = auth, _apple = apple;
  final FirebaseAuth _auth;
  final AppleSignInPort _apple;

  String? get currentUid => _auth.currentUser?.uid;

  Stream<String?> watchUid() => _auth.authStateChanges().map((u) => u?.uid);

  Future<Result<String, Failure>> signInWithApple() async {
    try {
      final cred = await _apple.requestCredential();
      final oauth = OAuthProvider('apple.com').credential(
        idToken: cred.idToken, rawNonce: cred.rawNonce,
      );
      final result = await _auth.signInWithCredential(oauth);
      final uid = result.user?.uid;
      if (uid == null) return const Err(AuthFailure('No uid in sign-in response'));
      return Ok(uid);
    } on AppleSignInCancelled {
      return const Err(AuthFailure('Sign-in cancelled'));
    } on FirebaseAuthException catch (e) {
      return Err(AuthFailure(e.message ?? e.code));
    } catch (e) {
      return Err(UnknownFailure(e.toString()));
    }
  }

  Future<void> signOut() => _auth.signOut();
}
