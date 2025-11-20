import 'package:auth_sdk/domain/repositories/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:auth_sdk/data/repositories/supabase_auth_repository_impl.dart';
import 'package:auth_sdk/presentation/routes/app_routes.dart';
import 'package:auth_sdk/presentation/theme/auth_theme.dart';

class AuthGlobals {
  static late AuthRepository authRepository;
}

class AuthApp extends StatefulWidget {
  final String supabaseUrl;
  final String supabaseKey;
  final Widget home;

  const AuthApp({
    super.key,
    required this.supabaseUrl,
    required this.supabaseKey,
    required this.home,
  });

  @override
  State<AuthApp> createState() => _AuthAppState();
}

class _AuthAppState extends State<AuthApp> {
  late Future<Map<String, ThemeData>> _themeFuture;

  @override
  void initState() {
    super.initState();
    // 1. Initialize Repository ONCE
    AuthGlobals.authRepository = SupabaseAuthRepository(
      supabaseUrl: widget.supabaseUrl,
      supabaseKey: widget.supabaseKey,
    );
    
    // 2. Start loading theme
    _themeFuture = MyTheme.fromImage('assets/images/auth.jpg');
  }

  @override
  Widget build(BuildContext context) {
    final appRouter = configureAppRouter(widget.home);

    // 3. Use FutureBuilder to wait for the theme
    return FutureBuilder<Map<String, ThemeData>>(
      future: _themeFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        final theme = snapshot.data ?? {};
        
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: appRouter,
          title: 'Auth SDK',
          // Safe access with fallbacks
          theme: theme['light'] ?? ThemeData.light(),
          darkTheme: theme['dark'] ?? ThemeData.dark(),
          themeMode: ThemeMode.system,
        );
      },
    );
  }
}