// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/controller/c_user.dart';
import 'package:qr_flutter/qr_flutter.dart';

class BarcodeTabungan extends StatefulWidget {
  const BarcodeTabungan({super.key});

  @override
  _BarcodeTabunganState createState() => _BarcodeTabunganState();
}

class _BarcodeTabunganState extends State<BarcodeTabungan> {
  final CUser _cUser = Get.put(CUser());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        titleSpacing: 0,
        title: const Text(
          'Barcode Tabungan',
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
            height: 390,
            margin: const EdgeInsets.symmetric(horizontal: 31, vertical: 21),
            decoration: BoxDecoration(
              boxShadow: const [
                BoxShadow(
                    blurRadius: 5.0, color: Colors.grey, offset: Offset(0, 5)),
              ],
              borderRadius: BorderRadius.circular(15.0),
              gradient: const LinearGradient(
                colors: [Colors.white, Colors.white],
              ),
            ),
            child: Column(
              children: <Widget>[
                const SizedBox(height: 10),
                Center(
                  child: Text('${_cUser.user.id_tabungan}',
                      style: GoogleFonts.getFont('Kanit',
                          fontSize: 19, color: Colors.black)),
                ),
                const SizedBox(height: 5),
                Center(
                  child: QrImageView(
                    version: 3,
                    backgroundColor: Colors.white,
                    // ignore: deprecated_member_use
                    foregroundColor: Colors.black,
                    errorCorrectionLevel: QrErrorCorrectLevel.M,
                    size: 310,
                    data: _cUser.user.id_tabungan ?? '',
                  ),
                ),
                const SizedBox(height: 5),
                const Center(
                  child: Text(
                    'Barcode ID Tabungan Siswa',
                    style: TextStyle(
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
