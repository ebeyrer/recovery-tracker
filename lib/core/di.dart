import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

import '../repositories/auth_repository.dart';

final getIt = GetIt.instance;

void registerInfra() {
  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  getIt.registerLazySingleton<AppleSignInPort>(() => RealAppleSignInPort());
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(auth: getIt(), apple: getIt()),
  );
}
