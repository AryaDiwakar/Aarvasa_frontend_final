import 'package:flutter/material.dart';

class BackgroundWrap extends StatelessWidget {
  final Widget child;

  const BackgroundWrap({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Column(
      children: [
        /// Top image & logo
        Expanded(
          flex: 5,
          child: Stack(
            children: [
              /// Background Image
              Image.asset(
                'assets/login_bg.png',
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),

              /// Logo
              Positioned(
                bottom: screenHeight * 0.26,
                left: screenWidth * 0.14,
                child: Image.asset(
                  'assets/aarvasa.png',
                  width: screenWidth * 0.32,
                ),
              ),
            ],
          ),
        ),

        /// Bottom Section
        Expanded(
          flex: 5,
          child: child,
        ),
      ],
    );
  }
}
