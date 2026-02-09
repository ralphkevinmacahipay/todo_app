import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

@RoutePage()
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF0F4F3),
      // resizeToAvoidBottomInset: false,
      body: Container(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset("assets/shape.png"),
              Center(child: Text("Welcome back", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold))),

              Align(alignment: Alignment.center, child: Image.asset("assets/image2.png")),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Gap(16),
                    TextFormField(
                      style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black),
                      decoration: InputDecoration(
                        hintText: "Enter your Email",
                        border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(100)),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    Gap(16),
                    TextFormField(
                      style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black),
                      decoration: InputDecoration(
                        hintText: "Enter Password",
                        border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(100)),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      obscureText: true,
                    ),
                  ],
                ),
              ),

              Align(
                alignment: Alignment.center,
                child: TextButton(
                  onPressed: () {},
                  child: Text("Forgot Password?", style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF50C2C9))),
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
                    Navigator.pushReplacementNamed(context, "/login");
                  },
                  child: Text("Login", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don’t have an account ?", style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black)),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, "/registration");
                    },
                    child: Text("Sign Up", style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF50C2C9))),
                  ),
                ],
              ),
              Gap(24),
            ],
          ),
        ),
      ),
    );
  }
}
