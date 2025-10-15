// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:tabungan/event/event_db.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:tabungan/controller/c_user.dart';
import 'package:tabungan/event/event_pref.dart';
import 'package:tabungan/model/user.dart';
import 'package:get/get.dart';

class Login2 extends StatefulWidget {
  const Login2({super.key});

  @override
  _Login2State createState() => _Login2State();
}

class _Login2State extends State<Login2> {
  final _controllerNohp = TextEditingController();
  final _controllerPass = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isHidePassword = true;

  void _togglePasswordVisibility() {
    setState(() {
      _isHidePassword = !_isHidePassword;
    });
  }

  late FToast fToast;

  final CUser _cUser = Get.put(CUser());

  void getUser() async {
    User? user = await EventPref.getUser();
    if (user != null) {
      _cUser.setUser(user);
      _controllerNohp.text = '${_cUser.user.username}';
    }
  }

  @override
  void initState() {
    getUser();
    super.initState();
    fToast = FToast();
    fToast.init(context);
  }

  @override
  Widget build(BuildContext context) {
    // Brand orange
    const orange = Color(0xFFFF5F0A);
    final size = MediaQuery.of(context).size;
    final w = size.width;
    final h = size.height;
    final double bottomHeight = (h * 0.26).clamp(150.0, 280.0);
    final double bottomWidth = w * 1.5;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Bottom orange ellipse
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

          // Content scrollable
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 36),
                  // Top logo
                  Center(
                    child: Image.asset(
                      'assets/New logo gusti artha sejahtera hijau 2.png',
                      width: 180,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Card login
                  Card(
                    color: const Color(0xFFF7F1F9),
                    elevation: 4,
                    shadowColor: Colors.black.withValues(alpha: 0.12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Center(
                              child: Text(
                                'Masuk',
                                style: GoogleFonts.roboto(
                                  color: orange,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Nomor Ponsel
                            TextFormField(
                              validator: (v) => (v == null || v.isEmpty)
                                  ? 'Nomor Ponsel harap diisi'
                                  : null,
                              controller: _controllerNohp,
                              keyboardType: TextInputType.phone,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              decoration: InputDecoration(
                                hintText: 'Nomor Ponsel',
                                hintStyle: TextStyle(
                                    color: Colors.grey[500], fontSize: 14),
                                errorStyle: const TextStyle(
                                    color: Colors.red, fontSize: 12),
                                isDense: true,
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide:
                                      const BorderSide(color: orange, width: 1),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide:
                                      const BorderSide(color: orange, width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide:
                                      const BorderSide(color: orange, width: 2),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                      color: Colors.red, width: 1),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                      color: Colors.red, width: 2),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 14),
                              ),
                            ),

                            const SizedBox(height: 12),

                            // Kata Sandi
                            TextFormField(
                              validator: (v) => (v == null || v.isEmpty)
                                  ? 'Kata sandi harap diisi'
                                  : null,
                              controller: _controllerPass,
                              obscureText: _isHidePassword,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              decoration: InputDecoration(
                                hintText: 'Kata Sandi',
                                hintStyle: TextStyle(
                                    color: Colors.grey[500], fontSize: 14),
                                errorStyle: const TextStyle(
                                    color: Colors.red, fontSize: 12),
                                isDense: true,
                                filled: true,
                                fillColor: Colors.white,
                                suffixIcon: IconButton(
                                  onPressed: _togglePasswordVisibility,
                                  icon: Icon(
                                    _isHidePassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: Colors.grey,
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide:
                                      const BorderSide(color: orange, width: 1),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide:
                                      const BorderSide(color: orange, width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide:
                                      const BorderSide(color: orange, width: 2),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                      color: Colors.red, width: 1),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                      color: Colors.red, width: 2),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 14),
                              ),
                            ),

                            const SizedBox(height: 8),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: GestureDetector(
                                onTap: showLupaPassword,
                                child: Text(
                                  'Lupa Password ?',
                                  style: GoogleFonts.roboto(
                                      fontSize: 13, color: Colors.grey[700]),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Button MASUK
                            SizedBox(
                              width: double.infinity,
                              height: 46,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: orange,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  elevation: 0,
                                ),
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    EventDB.login(_controllerNohp.text,
                                        _controllerPass.text);
                                    _controllerPass.clear();
                                  }
                                },
                                child: Text(
                                  'MASUK',
                                  style: GoogleFonts.roboto(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 14),
                            Center(
                              child: Text(
                                'kebijakan privasi',
                                style: GoogleFonts.roboto(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ),

                            const SizedBox(height: 16),

                            // Registrasi & Aktivasi
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                InkWell(
                                  onTap: _onRegistrasi,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset('assets/registrasi.png',
                                          width: 28, height: 28),
                                      const SizedBox(height: 6),
                                      Text('Registrasi',
                                          style: GoogleFonts.roboto(
                                              color: orange,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12)),
                                    ],
                                  ),
                                ),
                                InkWell(
                                  onTap: _onAktivasi,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset('assets/aktivasi.png',
                                          width: 28, height: 28),
                                      const SizedBox(height: 6),
                                      Text('Aktivasi',
                                          style: GoogleFonts.roboto(
                                              color: orange,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12)),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),
                            Center(
                              child: Text(
                                'Versi 1.0.1',
                                style: GoogleFonts.roboto(
                                    fontSize: 11, color: Colors.grey[600]),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                      height: bottomHeight *
                          0.7), // spacer so content not overlapped
                ],
              ),
            ),
          ),

          // Bottom caption over orange area
          Positioned(
            bottom: bottomHeight * 0.35,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                '© PT. Gusti Global Group',
                style: GoogleFonts.roboto(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onRegistrasi() {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.info,
      animType: AnimType.scale,
      title: 'Registrasi',
      desc: 'Silakan registrasi melalui menu yang tersedia atau hubungi admin.',
      btnOkOnPress: () {},
    ).show();
  }

  void _onAktivasi() {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.info,
      animType: AnimType.scale,
      title: 'Aktivasi',
      desc: 'Silakan aktivasi melalui menu yang tersedia atau hubungi admin.',
      btnOkOnPress: () {},
    ).show();
  }

  void showLupaPassword() {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.info,
      animType: AnimType.bottomSlide,
      title: 'Lupa Password',
      desc: 'Silakan Hubungi Admin',
      btnOkOnPress: () {},
    ).show();
  }

  void showDaftar() {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.info,
      animType: AnimType.bottomSlide,
      title: 'Info Ganti Akun Siswa',
      desc: 'Silakan Login Kemudian Logout',
      btnOkOnPress: () {},
    ).show();
  }
}
