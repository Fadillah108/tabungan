// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'dart:async';
import 'package:tabungan/introduction.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;

class LauncherPage extends StatefulWidget {
  const LauncherPage({super.key});

  @override
  _LauncherPageState createState() => _LauncherPageState();
}

class _LauncherPageState extends State<LauncherPage>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _scaleAnim;

  late final AnimationController _circleController;
  late final Animation<double> _circlePulse;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _scaleAnim = Tween<double>(begin: 0.9, end: 1.0).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _controller.forward();

    // Animasi floating untuk lingkaran (repeating)
    _circleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);
    _circlePulse = Tween<double>(begin: 0.96, end: 1.04).animate(
        CurvedAnimation(parent: _circleController, curve: Curves.easeInOut));

    openSplashScreen();
  }

  Future<Timer> openSplashScreen() async {
    //bisa diganti beberapa detik sesuai keinginan
    var durasiSplash = const Duration(seconds: 4);
    return Timer(durasiSplash, () {
      //pindah ke halaman home dengan animasi
      Navigator.of(context).pushReplacement(_animatedRoute(IntroScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    // Warna oranye sesuai mockup
    const orange = Color(0xFFFF5F0A);

    final size = MediaQuery.of(context).size;
    final w = size.width;
    final h = size.height;
    final double bottomHeight = (h * 0.20).clamp(140.0, 200.0);
    final double bottomWidth = w * 1.4;
    // Logo splash dengan ukuran lebih sedang
    final double logoWidth = math.min(400.0, math.max(280.0, w * 0.65));

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Lingkaran kecil kiri atas dengan animasi pulse
          Positioned(
            left: 18,
            top: 68,
            child: ScaleTransition(
              scale: _circlePulse,
              child: _orangeCircle(62, orange),
            ),
          ),
          // Lingkaran besar kanan atas dengan animasi pulse
          Positioned(
            right: -18,
            top: -32,
            child: ScaleTransition(
              scale: _circlePulse,
              child: _orangeCircle(160, orange),
            ),
          ),

          // Bidang oranye bawah berbentuk elips lebar
          Positioned(
            left: (w - bottomWidth) / 2,
            bottom: 0,
            child: Container(
              width: bottomWidth,
              height: bottomHeight,
              decoration: BoxDecoration(
                color: orange,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(bottomWidth),
                  topRight: Radius.circular(bottomWidth),
                ),
              ),
            ),
          ),

          // Logo di tengah dengan loading di bawahnya
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FadeTransition(
                  opacity: _fadeAnim,
                  child: ScaleTransition(
                    scale: _scaleAnim,
                    child: Image.asset(
                      'assets/New logo gusti artha sejahtera hijau 2.png',
                      width: logoWidth,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                // Loading indicator oranye - PERBESAR BIAR KELIATAN!!!
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const SizedBox(
                    width: 50,
                    height: 50,
                    child: CircularProgressIndicator(
                      strokeWidth: 5,
                      valueColor: AlwaysStoppedAnimation<Color>(orange),
                      backgroundColor: Color(0xFFFFE0CC),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Caption di dalam bidang oranye
          Positioned(
            bottom: bottomHeight * 0.38,
            left: 0,
            right: 0,
            child: Text(
              '© PT. Gusti Global Group',
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                letterSpacing: 0.8,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget helper untuk membuat lingkaran oranye dengan shadow berlapis (mewah)
  Widget _orangeCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          // Shadow pertama (dekat, gelap)
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            offset: const Offset(0, 4),
            blurRadius: 12,
            spreadRadius: 0,
          ),
          // Shadow kedua (jauh, soft)
          BoxShadow(
            color: color.withValues(alpha: 0.35),
            offset: const Offset(0, 8),
            blurRadius: 24,
            spreadRadius: -4,
          ),
          // Shadow ketiga (ambient glow)
          BoxShadow(
            color: color.withValues(alpha: 0.2),
            offset: const Offset(0, 0),
            blurRadius: 16,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }

  // Route dengan animasi fade + scale
  PageRouteBuilder _animatedRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 450),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final fade = CurvedAnimation(parent: animation, curve: Curves.easeOut);
        final scale = Tween<double>(begin: 0.98, end: 1.0)
            .animate(CurvedAnimation(parent: animation, curve: Curves.easeOut));
        return FadeTransition(
          opacity: fade,
          child: ScaleTransition(scale: scale, child: child),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _circleController.dispose();
    super.dispose();
  }
}
