import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset("assets/shape.png"),
          Align(alignment: Alignment.center, child: Image.asset("assets/undraw_done_checking_re_6vyx 1.png")),
          Center(child: Text("Gets things with TODs")),
        ],
      ),
    );
  }
}
