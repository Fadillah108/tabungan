// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/controller/c_user.dart';
import 'package:flutter/cupertino.dart';
import 'package:obscure_widget/obscure_widget.dart';
import 'package:tabungan/page/akun.dart';
import 'package:tabungan/page/barcode.dart';
import 'package:tabungan/page/list_tabungan.dart';
import 'package:tabungan/controller/fungsi.dart';

const primaryColor = Color(0xFF4169e1);
const whiteColor = Color(0xFFFFFFFF);

class KartuTabungan extends StatefulWidget {
  const KartuTabungan({super.key});

  @override
  _KartuTabunganState createState() => _KartuTabunganState();
}

int decimalDigit = 0;

class _KartuTabunganState extends State<KartuTabungan> {
  final CUser _cUser = Get.put(CUser());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        titleSpacing: 0,
        title: const Text(
          'ID Card Tabungan',
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white), // Ubah warna ikon
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[Asset.colorGreen, Asset.colorBlue])),
        ),
      ),
      body: ListView(
        children: [
          Container(
            height: 200,
            margin: const EdgeInsets.symmetric(horizontal: 31, vertical: 21),
            decoration: BoxDecoration(
              boxShadow: const [
                BoxShadow(
                    blurRadius: 5.0, color: Colors.grey, offset: Offset(0, 5)),
              ],
              borderRadius: BorderRadius.circular(15.0),
              gradient: LinearGradient(
                colors: [Asset.colorGreen, Asset.colorBlue],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(13.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Column(
                        children: <Widget>[
                          Image.asset(
                            "assets/chip.png",
                            width: 51,
                            height: 51,
                          ),
                        ],
                      ),
                      const SizedBox(
                        width: 180,
                      ),
                      Column(
                        children: <Widget>[
                          Image.asset(
                            "assets/logo.png",
                            width: 60,
                            height: 60,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text("${_cUser.user.id_tabungan}",
                      style: GoogleFonts.getFont('Kanit',
                          fontSize: 25,
                          color: const Color.fromARGB(255, 255, 255, 255))),
                  const SizedBox(
                    height: 0,
                  ),
                  Row(
                    children: <Widget>[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Status Tabungan : ",
                              style: GoogleFonts.getFont('Kanit',
                                  fontSize: 11,
                                  color: const Color.fromARGB(
                                      255, 255, 255, 255))),
                          Text("Aktif",
                              style: GoogleFonts.getFont('Kanit',
                                  fontSize: 17,
                                  color: const Color.fromARGB(
                                      255, 255, 255, 255))),
                          Text("${_cUser.user.nama}",
                              style: GoogleFonts.getFont('Kanit',
                                  fontSize: 19,
                                  color: const Color.fromARGB(
                                      255, 255, 255, 255))),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Material(
                  color: Colors.white, // button color
                  child: GestureDetector(
                    //splashColor: Colors.green, // splash color
                    onTap: () {
                      Get.to(() => const DaftarTabungan());
                    }, // button pressed
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: primaryColor,
                          child: Icon(
                            Icons.history,
                            size: 35,
                            color: whiteColor,
                          ),
                        ),
                        SizedBox(height: 8.0),
                        Text(
                          'History',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Material(
                  color: Colors.white, // button color
                  child: GestureDetector(
                    //splashColor: Colors.green, // splash color
                    onTap: () {
                      Get.to(() => const AkunTabungan());
                    }, // button pressed
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: primaryColor,
                          child: Icon(
                            Icons.lock_person_outlined,
                            size: 35,
                            color: whiteColor,
                          ),
                        ),
                        SizedBox(height: 8.0),
                        Text(
                          'Akun',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Material(
                  color: Colors.white, // button color
                  child: GestureDetector(
                    //splashColor: Colors.green, // splash color
                    onTap: () {
                      Get.to(() => const BarcodeTabungan());
                    }, // button pressed
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: primaryColor,
                          child: Icon(
                            Icons.qr_code_scanner,
                            size: 35,
                            color: whiteColor,
                          ),
                        ),
                        SizedBox(height: 8.0),
                        Text(
                          'Barcode',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16.0),
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(18.0),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey,
                  blurRadius: 16.0,
                  offset: Offset(0, -5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                _slidingBar,
                const SizedBox(height: 20),
                Text(
                  'Info Kartu Tabungan',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 16.0),
                const SizedBox(height: 10),
                _infoItem(
                  context,
                  label: 'ID Tabungan',
                  data: _cUser.user.id_tabungan ?? '',
                  icon: CupertinoIcons.creditcard_fill,
                ),
                _infoItem(
                  context,
                  label: 'Saldo',
                  data: CurrencyFormat.convertToIdr(
                      _cUser.user.saldo, decimalDigit),
                  icon: CupertinoIcons.money_dollar,
                ),
                _infoItem(
                  context,
                  label: 'Status',
                  data: 'Aktif',
                  icon: CupertinoIcons.check_mark_circled,
                ),
                _infoItem(
                  context,
                  label: 'Last Update',
                  data: _cUser.user.transaksi_terakhir ?? '',
                  icon: CupertinoIcons.calendar,
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget get _slidingBar {
    return Center(
      child: Container(
        height: 5.0,
        width: 50.0,
        margin: const EdgeInsets.only(bottom: 16.0),
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(5.0),
        ),
      ),
    );
  }

  Widget _infoItem(
    BuildContext context, {
    required String label,
    required String data,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(
            icon,
            color: primaryColor,
          ),
          const SizedBox(width: 8.0),
          Text(
            label,
            style: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Text(
            data,
            style: const TextStyle(
              fontSize: 16.0,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ).obscured(
            colorOpacity: 0.1,
            borderRadius: BorderRadius.circular(4.0),
          ),
        ],
      ),
    );
  }
}
