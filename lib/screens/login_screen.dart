import 'package:flutter/material.dart';
import '../widgets/custom_input.dart';
import '../widgets/rounded_button.dart';
import 'signup_screen.dart';
import '../constants/colors.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Column(
        children: [
          // Top Half - Background Image + Logo
          SizedBox(
            height: screenHeight * 0.50,
            width: double.infinity,
            child: Stack(
              children: [
                Image.asset(
                  'assets/login_bg.png',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  color: isDark ? Colors.black.withOpacity(0.4) : null,
                  colorBlendMode: isDark ? BlendMode.darken : null,
                ),
                Positioned(
                  bottom: screenHeight * 0.25,
                  left: screenWidth * 0.1,
                  child: Image.asset(
                    'assets/aarvasa.png',
                    width: screenWidth * 0.35,
                  ),
                ),
              ],
            ),
          ),

          // Bottom Half - Login Form
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                decoration: BoxDecoration(
                  color: isDark ? Colors.black : Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Title
                    Text(
                      "Welcome Back",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.amber : AppColors.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Inputs
                    const CustomInput(
                      icon: Icons.email_outlined,
                      hintText: "Enter Email id",
                    ),
                    const SizedBox(height: 16),
                    const CustomInput(
                      icon: Icons.lock_outline,
                      hintText: "Enter Password",
                      isPassword: true,
                    ),
                    const SizedBox(height: 10),

                    // Forgot Password
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: const Text(
                          "Forgot Password?",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.blueAccent,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Login Button
                    RoundedButton(
                      text: "Log In",
                      onPressed: () {
                        Navigator.pushNamed(context, '/buyRent');
                      },
                      // Optional: pass custom gradient if needed
                    ),
                    const SizedBox(height: 16),

                    // Signup
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: TextStyle(
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignupScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Sign up",
                            style: TextStyle(
                              color: isDark
                                  ? Colors.amber
                                  : AppColors.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
