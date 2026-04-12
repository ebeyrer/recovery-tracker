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

// PLACEHOLDER — replaced by real Random.secure + crypto.sha256 in Phase 12 (Task 12.0)
String _randomNonce() {
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
  final r = DateTime.now().microsecondsSinceEpoch;
  return List.generate(32, (i) => chars[(r >> i) & 0x3f % chars.length]).join();
}

// PLACEHOLDER — replaced in Phase 12
String _sha256(String s) => s;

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
