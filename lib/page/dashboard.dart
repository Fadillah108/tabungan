// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tabungan/controller/c_user.dart';
import 'package:tabungan/event/event_pref.dart';
import 'package:tabungan/model/user.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  _DashboardState createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final CUser _cUser = Get.put(CUser());
  int decimalDigit = 0;

  void getUser() async {
    User? user = await EventPref.getUser();
    if (user != null) {
      _cUser.setUser(user);
    }
  }

  @override
  void initState() {
    getUser();
    super.initState();
  }

  Future<void> refreshData() async {
    getUser();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFF4C00),
      body: RefreshIndicator(
        onRefresh: refreshData,
        child: ListView(
          physics: const ClampingScrollPhysics(),
          children: <Widget>[
            buildOrangeHeader(context),
            buildSaldoCard(context),
            buildMenuSection(context),
            buildInfoSection(context),
            buildMenabungSection(context),
          ],
        ),
      ),
    );
  }

  // Orange header with icons
  Widget buildOrangeHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 28, 16, 80),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFF4C00),
            Color(0xFFFF6B2C),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top app bar row: logo, saldo pill, mail with red dot
          Row(
            children: [
              // Logo kiri
              Image.asset(
                'assets/logo gas warna putih.png',
                height: 60,
                fit: BoxFit.contain,
                errorBuilder: (c, e, s) => const SizedBox(),
              ),
              const SizedBox(width: 12),
              // Saldo mini pill
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Text(
                      'RP.',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.visibility_off, color: Colors.white, size: 16),
                  ],
                ),
              ),
              const Spacer(),
              // Mail icon dengan red dot
              Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(Icons.mail_outline, color: Colors.white, size: 24),
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 22),
          // 4 fitur utama
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              buildTopAssetIcon('assets/Donate.png', 'Mulai Nabung', () {}),
              buildTopAssetIcon('assets/Exchange.png', 'Transfer', () {}),
              buildTopAssetIcon('assets/Request Money.png', 'Minta', () {}),
              buildTopAssetIcon('assets/Qr Code.png', 'Pindai', () {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildTopIcon(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.roboto(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Asset-based top icon (white)
  Widget buildTopAssetIcon(String assetPath, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                )
              ],
            ),
            child: Image.asset(
              assetPath,
              height: 28,
              width: 28,
              // Tint to white if possible; if asset is not tinted, it will show original color
              color: Colors.white,
              errorBuilder: (c, e, s) =>
                  const Icon(Icons.image_not_supported, color: Colors.white),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.roboto(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Quick actions white card overlapping (Isi Pulsa, Isi Kuota, Listrik, Pinjaman)
  Widget buildSaldoCard(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, -36),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            buildQuickAction('assets/Mobile Payment.png', 'Isi Pulsa'),
            buildQuickAction('assets/Signal.png', 'Isi Kuota'),
            buildQuickAction('assets/Idea.png', 'Listrik'),
            buildQuickAction('assets/pinjaman.png', 'Pinjaman'),
          ],
        ),
      ),
    );
  }

  Widget buildQuickAction(String assetPath, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFFF4C00).withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Image.asset(
            assetPath,
            height: 28,
            width: 28,
            color: const Color(0xFFFF4C00),
            errorBuilder: (c, e, s) =>
                const Icon(Icons.image, color: Color(0xFFFF4C00)),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.roboto(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF333333),
          ),
        )
      ],
    );
  }

  // Menu section with 4 tiles
  Widget buildMenuSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: buildMenuTile(
                  Icons.person_add,
                  'Ini Pulpen',
                  () {},
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: buildMenuTile(
                  Icons.bar_chart,
                  'Ini Kandai',
                  () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: buildMenuTile(
                  Icons.location_on,
                  'Lokasi',
                  () {},
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: buildMenuTile(
                  Icons.credit_card,
                  'Penarikan',
                  () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildMenuTile(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFFF4C00).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: const Color(0xFFFF4C00), size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF333333),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Info section with cards
  Widget buildInfoSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Info',
            style: GoogleFonts.roboto(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 180,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                buildInfoCard(
                  'Info Terkini',
                  'Informasi penting seputar tabungan',
                  'assets/slide1.png',
                ),
                const SizedBox(width: 12),
                buildInfoCard(
                  'Promo Spesial',
                  'Dapatkan bonus untuk member baru',
                  'assets/slide2.png',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildInfoCard(String title, String subtitle, String imagePath) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imagePath,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 100,
                  color: const Color(0xFFF0F0F0),
                  child: const Icon(Icons.image, size: 40, color: Colors.grey),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: GoogleFonts.roboto(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: GoogleFonts.roboto(
              fontSize: 12,
              color: const Color(0xFF666666),
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // Menabung section at bottom
  Widget buildMenabungSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFF4C00),
            Color(0xFFFF6B2C),
          ],
        ),
      ),
      child: Column(
        children: [
          Text(
            'Menabung Di',
            style: GoogleFonts.roboto(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            'Gusti Artha Sejahtera',
            style: GoogleFonts.roboto(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              buildBottomIcon(Icons.home, 'Home'),
              buildBottomIcon(Icons.account_balance, 'Bank'),
              buildBottomIcon(Icons.security, 'Secure'),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildBottomIcon(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, color: const Color(0xFFFF4C00), size: 32),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.roboto(
            fontSize: 12,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
