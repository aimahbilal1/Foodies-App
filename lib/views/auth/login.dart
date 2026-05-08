import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/auth_textfield.dart';
import '../home_screen.dart';
import 'sign_up.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.tertiary,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // TOP IMAGE
              Stack(
                children: [
                  Image.asset(
                    "assets/images/image.png",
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
          "Taste is waiting.",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.secondary,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          "Log in to explore the best flavors\nin your city and enjoy delicious meals.",
          style: TextStyle(
            color: AppColors.secondary,
            fontSize: 20,
            height: 1.5,
          ),
        ),
      ],
    ),
  ),
),
              

              // FORM CARD
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // EMAIL FIELD
                    GestureDetector(
                      onTap: () {},
                      child: const AuthTextField(
                        hint: "Email or Phone",
                        icon: Icons.person,
                      ),
                    ),

                    const SizedBox(height: 15),

                    // PASSWORD FIELD
                    GestureDetector(
                      onTap: () {},
                      child: const AuthTextField(
                        hint: "Password",
                        icon: Icons.lock,
                        isPassword: true,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // FORGOT PASSWORD
                    Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        onTap: () {
                          // Forgot Password Action
                        },
                        child: Text(
                          "Forgot Password?",
                          style: TextStyle(
                            color: AppColors.secondary,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // LOGIN BUTTON
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(30),
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const HomeScreen(),
                            ),
                          );
                        },
                        child: Container(
                          height: 55,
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
                              "Sign In to Foodies →",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    Text(
                      "Or continue with",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        socialButton("G"),
                        const SizedBox(width: 15),
                        socialButton(""),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // SIGN UP
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account? "),

                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const SignupScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Join the club",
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
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  Widget socialButton(String text) {
    return Container(
      height: 45,
      width: 45,
      decoration: BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}