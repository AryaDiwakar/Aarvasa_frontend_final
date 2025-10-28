import 'package:flutter/material.dart';
import '../widgets/gradientButton.dart';
import '../widgets/progressBar.dart';

class BuyRentScreen extends StatefulWidget {
  const BuyRentScreen({super.key});

  @override
  State<BuyRentScreen> createState() => _BuyRentScreenState();
}

class _BuyRentScreenState extends State<BuyRentScreen> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const OnboardingProgressBar(progress: 0.25),
              const SizedBox(height: 24),
              Text(
                "Are you looking to buy or rent a property?",
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),

              _buildOption("Rent", isDark),
              const SizedBox(height: 16),
              _buildOption("Buy", isDark),

              const Spacer(),

              // Skip button
              OutlinedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/propertyType');
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: isDark ? Colors.white : Colors.black,
                  side: BorderSide(color: isDark ? Colors.white : Colors.black),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text("Skip"),
              ),

              const SizedBox(height: 12),

              // Next button
              GradientButton(
                label: "Next",
                onPressed: selectedOption == null
                    ? null
                    : () {
                        Navigator.pushNamed(context, '/propertyType');
                      },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption(String label, bool isDark) {
    final isSelected = selectedOption == label;

    return InkWell(
      onTap: () {
        setState(() {
          selectedOption = label;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: isDark
                      ? [const Color(0xFF9E9E9E), const Color(0xFFFFEB3B)] // grey → yellow
                      : [const Color(0xFF9E9E9E), const Color(0xFFB9005B)], // grey → pink
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : (isDark ? Colors.white24 : Colors.black26),
          ),
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? null : Colors.transparent,
        ),
        child: Row(
          children: [
            Text(
              label,
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 16,
                fontWeight:
                    isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const Spacer(),
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color: isSelected
                  ? (isDark ? Colors.black : Colors.white) // stands out over gradient
                  : (isDark ? Colors.white : Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
