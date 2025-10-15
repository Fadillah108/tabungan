import 'package:flutter/material.dart';
import 'package:tabungan/home2.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tabungan/config/asset.dart';

class IntroScreen extends StatelessWidget {
  IntroScreen({super.key});

  ///Changed a little bit of buttons styling and text for the thumbnail lol
  ///Thanks for coming here :-)
  final List<PageViewModel> pages = [
    PageViewModel(
      title: 'Daftar Akun Tabungan',
      body:
          'Membuat akun Tabungan Siswa bisa melalui https://tabungan.boash.sch.id/',
      image: Center(child: Image.asset('assets/slide1.png')),
      decoration: const PageDecoration(
        titleTextStyle: TextStyle(
          fontSize: 25.0,
          fontWeight: FontWeight.bold,
          color: Color(0xFFFF4C00),
        ),
      ),
    ),
    PageViewModel(
      title: 'Menabung Menjadi Mudah',
      body:
          'Menabung dengan mendatangi Ruangan Tabungan Siswa di Sekolah untuk bertemu dengan Petugas',
      image: Center(child: Image.asset('assets/slide2.png')),
      decoration: const PageDecoration(
        titleTextStyle: TextStyle(
          fontSize: 25.0,
          fontWeight: FontWeight.bold,
          color: Color(0xFFFF4C00),
        ),
      ),
    ),
    PageViewModel(
      title: 'Keamanan Tabungan',
      body:
          'Uang Tabungan anda akan tersimpan aman di Tabungan Sekolah jadi tidak perlu khawatir',
      image: Center(child: Image.asset('assets/slide3.png')),
      decoration: const PageDecoration(
        titleTextStyle: TextStyle(
          fontSize: 25.0,
          fontWeight: FontWeight.bold,
          color: Color(0xFFFF4C00),
        ),
      ),
    ),
    PageViewModel(
      title: 'Bisa Transfer Saldo',
      body:
          'Transfer Saldo Tabungan ke sesama pengguna Tabungan Siswa dengan mudah dan cepat',
      image: Center(child: Image.asset('assets/slide4.png')),
      decoration: const PageDecoration(
        titleTextStyle: TextStyle(
          fontSize: 25.0,
          fontWeight: FontWeight.bold,
          color: Color(0xFFFF4C00),
        ),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        titleSpacing: 0,
        title: Image.asset(
          'assets/New logo gusti artha sejahtera hijau 2.png',
          width: 130.0,
          errorBuilder: (context, error, stackTrace) {
            return const Text(
              'PT. Gusti Global Group',
              style: TextStyle(
                color: Color(0xFFFF4C00),
                fontWeight: FontWeight.bold,
              ),
            );
          },
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[Asset.colorWhite, Asset.colorWhite],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(12, 80, 12, 12),
        child: IntroductionScreen(
          pages: pages,
          dotsDecorator: DotsDecorator(
            size: const Size(5, 5),
            color: const Color(0xFFFF4C00).withValues(alpha: 0.3),
            activeSize: const Size.square(10),
            activeColor: const Color(0xFFFF4C00),
          ),
          showDoneButton: true,
          done: const Text(
            'Selesai',
            style: TextStyle(
              fontSize: 15,
              color: Color(0xFFFF4C00),
            ),
          ),
          showSkipButton: true,
          skip: const Text(
            'Skip',
            style: TextStyle(
              fontSize: 15,
              color: Color(0xFFFF4C00),
            ),
          ),
          showNextButton: true,
          next: const Icon(
            Icons.arrow_forward,
            size: 25,
            color: Color(0xFFFF4C00),
          ),
          onDone: () => onDone(context),
          curve: Curves.bounceOut,
        ),
      ),
    );
  }

  // ignore: strict_top_level_inference
  void onDone(context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('ON_BOARDING', false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const Beranda()),
    );
  }
}
