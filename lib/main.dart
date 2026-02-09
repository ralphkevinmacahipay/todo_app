import 'package:flutter/material.dart';
import 'package:todo_app/app/app_router/app_router.dart';
import 'package:todo_app/features/login_feature/presentation/login_screen.dart';
import 'package:todo_app/features/registration_feature/registration_screen.dart';
import 'package:todo_app/features/splash_feature/splash_screen.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.system,
      title: 'Flutter Demo',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/registration': (context) => const RegistrationScreen(),
      },
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
    );
  }
}
