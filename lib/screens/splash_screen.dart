import 'dart:async';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_theme.dart';

class IslamicSplashScreen extends StatefulWidget {
  final Color themeColor;
  final String logoAssetPath; // Path to your asset image
  final Widget nextScreen; // The screen to navigate to after 10 seconds

  const IslamicSplashScreen({
    super.key,
    required this.themeColor,
    required this.logoAssetPath,
    required this.nextScreen,
  });

  @override
  State<IslamicSplashScreen> createState() => _IslamicSplashScreenState();
}

class _IslamicSplashScreenState extends State<IslamicSplashScreen> {
  @override
  void initState() {
    super.initState();
    // Logic: Wait 10 seconds then route to home
    Timer(const Duration(seconds: 10), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => widget.nextScreen),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // text style helper
    TextStyle arabicStyle = AppTheme.arabicTextStyle.copyWith(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: widget.themeColor,
    );

    TextStyle urduStyle = AppTheme.urduTextStyle.copyWith(
      fontSize: 20,
      fontWeight: FontWeight.w500,
      color: Theme.of(context).brightness == Brightness.dark 
          ? AppColors.textPrimary 
          : Colors.black87,
    );

    // Get screen height to check for overflow risk
    final size = MediaQuery.of(context).size;

    return Scaffold(
      // Using theme's background color
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          // 1. TOP: Islamic Arch Shape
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
                      widget.themeColor,
                      widget.themeColor.withOpacity(0.8),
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
                  
                  // 2. Logo in Circle
                  Container(
                    padding: const EdgeInsets.all(4), // Border width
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
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.white,
                      backgroundImage: AssetImage(widget.logoAssetPath), 
                    ),
                  ),

                  const Spacer(flex: 1),

                  // 3. Complete Bismillah
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "بِسْمِ ٱللَّٰهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ",
                      style: arabicStyle,
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 4. Salam Text
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "السَّلاَمُ عَلَيْكُمْ وَرَحْمَةُ اللهِ وَبَرَكَاتُهُ",
                      style: arabicStyle.copyWith(fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // 5. Darood / Salutation Text
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Text(
                      "حضرت محمد خاتم النبیین صلی اللہ علیہ و آلہ وسلم \n پر لاکھوں کروڑوں درود و سلام",
                      style: urduStyle,
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 4. Salam Text
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ",
                      style: arabicStyle.copyWith(fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const Spacer(flex: 3),
                ],
              ),
            ),
          ),

          // 6. FOOTER: Islamic/Wave Shape
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: size.height * 0.15,
            child: ClipPath(
              clipper: FooterWaveClipper(),
              child: Container(
                color: widget.themeColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Custom Clippers for Shapes ---

// Creates a "Mihrab" (Arch) style curve
class IslamicArchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height * 0.75);
    
    // First curve (going up)
    path.quadraticBezierTo(
      size.width * 0.25, size.height * 0.75, 
      size.width * 0.5, size.height // Peak of the arch
    );
    
    // Second curve (going down)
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

// Creates a smooth footer wave
class FooterWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, size.height);
    path.lineTo(0, size.height * 0.2); // Start point

    path.quadraticBezierTo(
      size.width * 0.5, 0, // Control point (top of wave)
      size.width, size.height * 0.2 // End point
    );

    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
