import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

import '../repositories/auth_repository.dart';
import '../repositories/entries_repository.dart';
import '../repositories/notifications_repository.dart';
import '../repositories/pdf_repository.dart';
import '../repositories/user_repository.dart';

final getIt = GetIt.instance;

void registerInfra() {
  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  getIt.registerLazySingleton<AppleSignInPort>(() => RealAppleSignInPort());
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(auth: getIt(), apple: getIt()),
  );
  getIt.registerLazySingleton<UserRepository>(
    () => UserRepository(firestore: getIt()),
  );
  getIt.registerLazySingleton<EntriesRepository>(
    () => EntriesRepository(firestore: getIt()),
  );
  getIt.registerLazySingleton<NotificationsPort>(() => RealNotificationsPort());
  getIt.registerLazySingleton<NotificationsRepository>(
    () => NotificationsRepository(port: getIt()),
  );
  getIt.registerLazySingleton<PdfRepository>(() => PdfRepository());
}
