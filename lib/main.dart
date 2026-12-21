import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/resturant.dart';
import 'services/auth/auth_gate.dart';
import 'themes/theme_provider.dart';

// Firebase
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تشغيل Firebase وربطه بالإعدادات الخاصة بالتطبيق
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => StreamBuilder<User?>(
    stream: FirebaseAuth.instance.authStateChanges(),
    builder: (context, session) => ChangeNotifierProvider(
      key: ValueKey(session.data?.uid),
      create: (_) => Resturant(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: AuthGate(session: session),
        theme: context.watch<ThemeProvider>().currentTheme,
      ),
    ),
  );
}
