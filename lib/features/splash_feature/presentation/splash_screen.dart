import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/app/app_router/app_router.dart';

@RoutePage()
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset("assets/shape.png"),
          Align(alignment: Alignment.center, child: Image.asset("assets/undraw_done_checking_re_6vyx 1.png")),
          Gap(16),
          Center(child: Text("Gets things with TODs", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold))),
          Gap(16),
          Align(
            alignment: Alignment.center,
            child: Text(
              "Lorem ipsum dolor sit amet consectetur. Eget sit nec et euismod. Consequat urna quam felis interdum quisque. Malesuada adipiscing tristique ut eget sed.",
              textAlign: TextAlign.center,
            ),
          ),
          Spacer(),
          Align(
            alignment: Alignment.bottomCenter,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(343, 56),
                backgroundColor: const Color(0xFF50C2C9),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {
                context.router.replace(RegistrationRoute());
              },
              child: Text("Get Started", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
            ),
          ),
          Gap(24),
        ],
      ),
    );
  }
}
