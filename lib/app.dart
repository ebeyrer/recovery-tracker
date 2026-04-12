import 'package:flutter/material.dart';

import 'core/theme.dart';

class RecoveryTrackerApp extends StatelessWidget {
  const RecoveryTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recovery Tracker',
      theme: buildTheme(),
      home: const Scaffold(body: Center(child: Text('Recovery Tracker'))),
    );
  }
}
