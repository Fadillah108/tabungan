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
      backgroundColor: const Color(0xFFF9F9F9),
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

  // 🔶 HEADER ORANGE SESUAI MOCKUP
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
                height: 56,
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
                  const Icon(Icons.mail_outline, color: Colors.white, size: 26),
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
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              buildTopAssetIcon('assets/Donate.png', 'Mulai Nabung', () {}),
              const SizedBox(width: 18),
              buildTopAssetIcon('assets/Exchange.png', 'Transfer', () {}),
              const SizedBox(width: 18),
              buildTopAssetIcon('assets/Request Money.png', 'Minta', () {}),
              const SizedBox(width: 18),
              buildTopAssetIcon('assets/Qr Code.png', 'Pindai', () {}),
            ],
          ),
        ],
      ),
    );
  }

  // Asset-based top icon (white)
  Widget buildTopAssetIcon(String assetPath, String label, VoidCallback onTap) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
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
              height: 36,
              width: 36,
              // Tint to white if possible; if asset is not tinted, it will show original color
              color: Colors.white,
              errorBuilder: (c, e, s) =>
                  const Icon(Icons.image_not_supported, color: Colors.white),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.roboto(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // 🔸 CARD PUTIH MENU CEPAT (ISI PULSA, KUOTA, LISTRIK, PINJAMAN)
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
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFF4C00).withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Image.asset(
            assetPath,
            height: 36,
            width: 36,
            color: const Color(0xFFFF4C00),
            errorBuilder: (c, e, s) =>
                const Icon(Icons.image, color: Color(0xFFFF4C00)),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.roboto(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF333333),
          ),
        )
      ],
    );
  }

  // 🔸 MENU SECTION (hidden for now, sesuai mockup tidak ada)
  Widget buildMenuSection(BuildContext context) {
    return const SizedBox.shrink();
  }

  // 🔸 INFO SECTION (judul Info + kartu putih dengan slider horizontal)
  Widget buildInfoSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Info',
            style: GoogleFonts.roboto(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: SizedBox(
              height: 170,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _buildInfoCardItem(
                    title: 'Materi & kegiatan di sekolah',
                    imagePath: 'assets/slide1.png',
                  ),
                  const SizedBox(width: 12),
                  _buildInfoCardItem(
                    title: 'Update fasilitas terbaru',
                    imagePath: 'assets/slide2.png',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCardItem(
      {required String title, required String imagePath}) {
    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Image.asset(
              imagePath,
              height: 110,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => Container(
                height: 110,
                color: const Color(0xFFF0F0F0),
                alignment: Alignment.center,
                child: const Icon(Icons.image, color: Colors.grey),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.roboto(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF333333),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
            child: Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF1F5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Baca',
                    style: GoogleFonts.roboto(
                      fontSize: 11,
                      color: const Color(0xFF333333),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  // 🔸 SECTION BAWAH "Menabung Di Gusti Artha Sejahtera" + 3 kartu
  Widget buildMenabungSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Orange band with heading and logo
        Container(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
          color: const Color(0xFFFF4C00),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Menabung Di',
                      style: GoogleFonts.roboto(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Gusti Artha Sejahtera',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w700, // Bold
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        height: 1.4,
                        fontWeight: FontWeight.w500, // Medium
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Image.asset(
                'assets/logo gas warna putih.png',
                height: 64,
                fit: BoxFit.contain,
                errorBuilder: (c, e, s) => const SizedBox.shrink(),
              ),
            ],
          ),
        ),

        // Three feature cards
        Container(
          color: const Color(0xFFFF4C00),
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 22),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _bottomFeatureCard('assets/registrasi.png'),
              _bottomFeatureCard('assets/Exchange.png'),
              _bottomFeatureCard('assets/Qr Code.png'),
            ],
          ),
        ),

        // Alternating feature list (Daftar, Menabung, Keamanan, Transfer)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Column(
            children: [
              _featureRow(
                title: 'Daftar Akun Tabungan',
                body:
                    'Membuat akun tabungan dapat melalui Website atau Aplikasi Tabungan Koperasi Gusti Artha Sejahtera',
                assetPath: 'assets/slide1.png',
                iconLeft: false,
              ),
              const SizedBox(height: 22),
              _featureRow(
                title: 'Menabung Menjadi Mudah',
                body:
                    'Menabung lebih mudah dengan mendatangi Ruangan Tabungan Koperasi di PT. Gusti Business Distrik untuk bertemu dengan Petugas.',
                assetPath: 'assets/slide2.png',
                iconLeft: true,
              ),
              const SizedBox(height: 22),
              _featureRow(
                title: 'Keamanan Tabungan',
                body:
                    'Uang Tabungan anda akan tersimpan aman di Tabungan Koperasi jadi tidak perlu khawatir untuk menabung.',
                assetPath: 'assets/slide3.png',
                iconLeft: false,
              ),
              const SizedBox(height: 22),
              _featureRow(
                title: 'Bisa Transfer Saldo',
                body:
                    'Transfer Saldo Tabungan ke sesama pengguna Tabungan Koperasi dengan mudah dan cepat.',
                assetPath: 'assets/slide4.png',
                iconLeft: true,
              ),
            ],
          ),
        ),

        // Footer abu-abu dengan logo GAS hitam dan deskripsi
        Container(
          margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F1F4),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/logo gas hitam.png',
                height: 36,
                fit: BoxFit.contain,
                errorBuilder: (c, e, s) => const SizedBox.shrink(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dengan tabungan Tabungan Koperasi Gusti Artha Sejahtera, Anda bisa menabung dengan mudah, cepat dan aman.',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        height: 1.5,
                        fontWeight: FontWeight.w600, // SemiBold
                        color: const Color(0xFF333333),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '© PT. Gusti Global Group',
                      style: GoogleFonts.roboto(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF333333),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _bottomFeatureCard(String assetPath) {
    return Container(
      width: (MediaQuery.of(context).size.width - 16 - 16 - 16) / 3,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Center(
        child: Image.asset(
          assetPath,
          height: 40,
          fit: BoxFit.contain,
          color: const Color(0xFFFF4C00),
          errorBuilder: (c, e, s) =>
              const Icon(Icons.image, color: Color(0xFFFF4C00)),
        ),
      ),
    );
  }

  // Helper: alternating feature row (icon left/right)
  Widget _featureRow({
    required String title,
    required String body,
    required String assetPath,
    required bool iconLeft,
  }) {
    final textColumn = Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600, // SemiBold
              color: const Color(0xFF0B0B0B),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            style: GoogleFonts.poppins(
              fontSize: 12,
              height: 1.5,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF3A3A3A),
            ),
          ),
        ],
      ),
    );

    final iconBox = Container(
      width: 92,
      height: 92,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Center(
        child: Image.asset(
          assetPath,
          height: 60,
          fit: BoxFit.contain,
          errorBuilder: (c, e, s) =>
              const Icon(Icons.image, color: Colors.grey),
        ),
      ),
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: iconLeft
          ? [iconBox, const SizedBox(width: 16), textColumn]
          : [textColumn, const SizedBox(width: 16), iconBox],
    );
  }
}
