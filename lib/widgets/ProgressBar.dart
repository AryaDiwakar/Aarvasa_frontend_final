import 'package:flutter/material.dart';

class OnboardingProgressBar extends StatelessWidget {
  final double progress; // from 0.0 to 1.0

  const OnboardingProgressBar({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      value: progress,
      backgroundColor: Colors.white24,
      valueColor: const AlwaysStoppedAnimation(Color(0xFF6E1B3A)),
      minHeight: 4,
    );
  }
}
