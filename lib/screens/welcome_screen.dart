import 'dart:async';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_theme.dart';
import 'home_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    // Logic: Wait 3 seconds then route to home
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Reusing the theme color from SplashScreen logic or defaulting to gold
    const Color themeColor = AppColors.goldAccent;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // 1. TOP: Islamic Arch Shape (Reused visuals for consistency)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.35,
            child: ClipPath(
              clipper: IslamicArchClipper(),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      themeColor,
                      themeColor.withOpacity(0.8),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 2. CENTER CONTENT
          SafeArea(
            child: SizedBox(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   const Spacer(flex: 2),

                  // Logo
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.white,
                      backgroundImage: AssetImage('assets/images/logo.png'), 
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Name Row 1: Urdu
                  Text(
                    "بسم اللہ کی فضیلت",
                    style: AppTheme.urduTextStyle.copyWith(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).brightness == Brightness.dark 
                          ? AppColors.textPrimary 
                          : Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 10),

                  // Name Row 2: English
                  Text(
                    "Bismillah Ki Fazeelat",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Roboto', // Or default sans
                      color: Theme.of(context).brightness == Brightness.dark 
                          ? AppColors.textPrimary.withOpacity(0.9) 
                          : Colors.black87.withOpacity(0.9),
                    ),
                    textAlign: TextAlign.center,
                  ),

                   const Spacer(flex: 3),
                ],
              ),
            ),
          ),

          // 3. FOOTER: Wave Shape
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: size.height * 0.15,
            child: ClipPath(
              clipper: FooterWaveClipper(),
              child: Container(
                color: themeColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Reused Clippers for Visual Consistency with SplashScreen ---

class IslamicArchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height * 0.75);
    path.quadraticBezierTo(
      size.width * 0.25, size.height * 0.75, 
      size.width * 0.5, size.height 
    );
    path.quadraticBezierTo(
      size.width * 0.75, size.height * 0.75, 
      size.width, size.height * 0.75
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }
  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class FooterWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, size.height);
    path.lineTo(0, size.height * 0.2);
    path.quadraticBezierTo(
      size.width * 0.5, 0, 
      size.width, size.height * 0.2 
    );
    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }
  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
