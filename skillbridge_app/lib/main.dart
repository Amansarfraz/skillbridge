import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Portrait only — exam and form screens are designed for it.
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // Phase 2: `await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);`

  runApp(const ProviderScope(child: SkillBridgeApp()));
}
