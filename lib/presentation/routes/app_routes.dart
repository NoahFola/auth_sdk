import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../pages/login_page.dart';
import '../pages/signup_page.dart';

// Define your router configuration here
// final GoRouter appRouter = GoRouter(
//   initialLocation: '/login',
//   routes: [
//     GoRoute(
//       path: '/login',
//       builder: (context, state) => const LoginPage(),
//     ),
//     GoRoute(
//       path: '/signup',
//       builder: (context, state) => const SignupPage(),
//     ),
//     // Added a placeholder Home route so your login redirection works
//     GoRoute(
//       path: '/home',
//       builder: (context, state) => const Scaffold(
//         body: Center(child: Text("Welcome Home!")),
//       ),
//     ),
//   ],
// );



GoRouter configureAppRouter(Widget? home) {
  final GoRouter appRouter = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupPage(),
      ),
      // Added a placeholder Home route so your login redirection works
      GoRoute(
        path: '/home',
        builder: (context, state) => home ?? const DefaultHomePage()
      ),
    ],
  );

  return appRouter;
}



class DefaultHomePage extends StatelessWidget {
  const DefaultHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle_outline, size: 60),
            SizedBox(height: 16),
            Text(
              "Logged in successfully",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text("No custom home page supplied."),
          ],
        ),
      ),
    );
  }
}
