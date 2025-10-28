import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/background_wrap.dart';
import '../widgets/signup_form.dart';
import '../main.dart'; // <-- for ThemeProvider

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context).themeMode == ThemeMode.dark;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
      body: BackgroundWrap(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            decoration: BoxDecoration(
              color: isDark ? Colors.black : Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),
            height: MediaQuery.of(context).size.height * 0.65,
            child: const SignupForm(),
          ),
        ),
      ),
    );
  }
}
