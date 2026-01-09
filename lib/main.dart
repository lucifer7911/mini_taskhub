import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app/theme_provider.dart';
import 'dashboard/task_provider.dart';
import 'auth/auth_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// 🔹 SUPABASE INIT (UNCHANGED)
  await Supabase.initialize(
    url: 'https://ibwmdntwrhzyjgnrpsmj.supabase.co',
    anonKey: 'sb_publishable_yhNLxFbpnGreBVmbyhD0vg_BnDjb8Bi',
  );

  /// 🔍 AUTH DEBUG LOGS (UNCHANGED)
  Supabase.instance.client.auth.onAuthStateChange.listen((data) {
    debugPrint('AUTH STATE CHANGED: ${data.event}');
    debugPrint('Session: ${data.session}');
  });

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, theme, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: theme.theme,
          home: const AuthGate(),
        );
      },
    );
  }
}
