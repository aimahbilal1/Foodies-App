import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/auth_textfield.dart';
import 'package:foodies_app/views/auth/login.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.tertiary,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // TOP IMAGE SECTION
              Stack(
                children: [
                  Image.asset(
                    "assets/images/welcome_dishes.png",
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),

                  Container(
                    height: 250,
                    width: double.infinity,
                    color: Colors.black.withOpacity(0.15),
                  ),

                  Positioned(
                    left: 20,
                    top: 20,
                    child: Text(
                      "Foodies",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.secondary,
                      ),
                    ),
                  ),
                ],
              ),

              // TEXT BELOW IMAGE

              // TEXT BELOW IMAGE
Align(
  alignment: Alignment.centerLeft,
  child: Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: 25,
      vertical: 20,
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Welcome to Foodies",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.secondary,
          ),
        ),

        const SizedBox(height: 8),
      ],
    ),
  ),
),

              // FORM CARD
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkGray,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const AuthTextField(
                      hint: "Phone Number",
                      icon: Icons.phone,
                    ),
                    const AuthTextField(
                      hint: "Email Address",
                      icon: Icons.email,
                    ),
                    const AuthTextField(
                      hint: "Set Password",
                      icon: Icons.lock,
                      isPassword: true,
                    ),
                    const AuthTextField(
                      hint: "Confirm Password",
                      icon: Icons.lock,
                      isPassword: true,
                    ),

                    const SizedBox(height: 20),

                    // BUTTON
                   GestureDetector(
  onTap: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
    );
  },
  child: Container(
    height: 50,
    width: double.infinity,
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          AppColors.primary,
          AppColors.secondary,
        ],
      ),
      borderRadius: BorderRadius.circular(30),
    ),
    child: const Center(
      child: Text(
        "Sign Up →",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  ),
),

                    const SizedBox(height: 10),

                    Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    const Text("Already have an account? "),
    GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const LoginScreen(),
          ),
        );
      },
      child: Text(
        "Log In",
        style: TextStyle(
          color: AppColors.secondary,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  ],
),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}