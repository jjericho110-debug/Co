import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme.dart';

import 'providers/auth_provider.dart';
import 'providers/game_provider.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProxyProvider<AuthProvider, GameProvider>(
          create: (context) => GameProvider(context.read<AuthProvider>()),
          update: (context, auth, previous) => GameProvider(auth),
        ),
      ],
      child: const HumanOSApp(),
    ),
  );
}

class HumanOSApp extends StatelessWidget {
  const HumanOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HumanOS Debugger',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: const LoginScreen(),
    );
  }
}
