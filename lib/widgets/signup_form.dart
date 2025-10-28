import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/colors.dart';
import '../main.dart'; // For ThemeProvider
import '../screens/login_screen.dart';
import '../screens/otp_screen.dart'; // adjust the path
 // For navigation
class SignupForm extends StatelessWidget {
  const SignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context).themeMode == ThemeMode.dark;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 12),
            Text(
              "Get Started",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.amber : Colors.black,
              ),
            ),
            const SizedBox(height: 25),

            // Email
            _buildTextField(
              label: "Enter Email id",
              icon: Icons.email_outlined,
              isDark: isDark,
            ),
            const SizedBox(height: 16),

            // Password
            _buildTextField(
              label: "Enter Password",
              icon: Icons.lock_outline,
              isDark: isDark,
              obscure: true,
              suffixIcon: Icons.visibility,
            ),
            const SizedBox(height: 16),

            // Confirm Password
            _buildTextField(
              label: "Confirm Password",
              icon: Icons.lock_outline,
              isDark: isDark,
              obscure: true,
            ),
            const SizedBox(height: 25),

            // 🔘 Sign Up Button with Gradient (dark mode only)
            Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: isDark
                    ? const LinearGradient(
                        colors: [Colors.amber, Colors.brown],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      )
                    : null,
                color: isDark ? null : AppColors.primary,
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => OtpScreen()),
  );
},

                child: const Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // OR Divider
            Row(
              children: const [
                Expanded(child: Divider()),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text("or continue with"),
                ),
                Expanded(child: Divider()),
              ],
            ),

            const SizedBox(height: 16),

            // Google Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                icon: Image.asset(
                  'assets/icons/logo.png',
                  height: 24,
                ),
                label: const Text("Google"),
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: isDark ? Colors.white54 : Colors.black45,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  foregroundColor: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Login Link
            GestureDetector(
              onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => LoginScreen()),
  );
},
              child: Text.rich(
                TextSpan(
                  text: "Already have an account? ",
                  style: TextStyle(
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                  children: const [
                    TextSpan(
                      text: "Login",
                      style: TextStyle(
                        color: Color(0xFF6E1B3A),
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Text Field Widget
  Widget _buildTextField({
    required String label,
    required IconData icon,
    required bool isDark,
    bool obscure = false,
    IconData? suffixIcon,
  }) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        filled: true,
        fillColor: isDark ? const Color(0xFF2A2A2A) : const Color(0xFFF2F2F2),
        labelText: label,
        labelStyle: TextStyle(
          color: isDark ? Colors.white70 : Colors.black54,
        ),
        prefixIcon: Icon(icon, color: isDark ? Colors.white70 : AppColors.primary),
        suffixIcon: suffixIcon != null
            ? Icon(suffixIcon, color: isDark ? Colors.white54 : Colors.black45)
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      style: TextStyle(color: isDark ? Colors.white : Colors.black),
    );
  }
}
