import 'package:flutter/material.dart';
import 'package:todo_app/app/app_router/app_router.dart';
import 'package:todo_app/features/login_feature/presentation/login_screen.dart';
import 'package:todo_app/features/splash_feature/presentation/splash_screen.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      routes: {'/': (context) => const SplashScreen(), '/login': (context) => const LoginScreen()},
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
    );
  }
}
