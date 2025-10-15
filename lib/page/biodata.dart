// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/controller/c_user.dart';
import 'package:tabungan/controller/fungsi.dart';

class Biodata extends StatefulWidget {
  const Biodata({super.key});

  @override
  _BiodataState createState() => _BiodataState();
}

class _BiodataState extends State<Biodata> {
  final CUser _cUser = Get.put(CUser());

  int decimalDigit = 0;

  @override
  Widget build(BuildContext context) {
    var styleText = const TextStyle(
      fontSize: 15,
    );
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        titleSpacing: 0,
        title: const Text(
          'Biodata',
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
        // actions: <Widget>[
        //   IconButton(
        //     icon: Icon(Icons.exit_to_app),
        //     onPressed: () {
        //       EventPref.clear();
        //       Get.offAll(Login());
        //     },
        //   ),
        // ],
      ),
      body: ListView(
        children: [
          const SizedBox(height: 30),
          Center(
            child: Stack(
              children: <Widget>[
                CircleAvatar(
                  radius: 10 * 5,
                  backgroundImage: NetworkImage(
                    "https://tabungan.boash.sch.id/assets/images/${_cUser.user.foto ?? 'user.png'}",
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(width: 5, color: Asset.colorBlue),
                    ),
                  ),
                ),
                // Align(
                //   alignment: Alignment.bottomRight,
                //   child: Container(
                //     height: 10 * 2.5,
                //     width: 10 * 2.5,
                //     decoration: BoxDecoration(
                //       color: Asset.colorGreen,
                //       shape: BoxShape.circle,
                //     ),
                //     child: Center(
                //       heightFactor: 10 * 1.5,
                //       widthFactor: 10 * 1.5,
                //       child: Icon(
                //         LineAwesomeIcons.pen,
                //         color: Colors.white,
                //         size: 15,
                //       ),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          ListTile(
            tileColor: Asset.colorBlue,
            title: Text(
              'Biodata',
              style: GoogleFonts.getFont('Kanit',
                  fontSize: 20,
                  color: const Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Text('Nama : ${_cUser.user.nama ?? ''}', style: styleText),
                const SizedBox(height: 8),
                Text('Jenis Kelamin : ${_cUser.user.jk ?? ''}',
                    style: styleText),
                const SizedBox(height: 8),
                Text('Tempat Lahir : ${_cUser.user.tempat_lahir ?? ''}',
                    style: styleText),
                const SizedBox(height: 8),
                Text('Tanggal Lahir : ${_cUser.user.tanggal_lahir ?? ''}',
                    style: styleText),
                const SizedBox(height: 8),
                Text('Alamat : ${_cUser.user.alamat ?? ''}', style: styleText),
                const SizedBox(height: 30),
              ],
            ),
          ),
          ListTile(
            tileColor: Asset.colorBlue,
            title: Text(
              'Orang Tua',
              style: GoogleFonts.getFont('Kanit',
                  fontSize: 20,
                  color: const Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Text('Nama Ibu: ${_cUser.user.nama_ibu ?? ''}',
                    style: styleText),
                const SizedBox(height: 8),
                Text('Nama Ayah : ${_cUser.user.nama_ayah ?? ''}',
                    style: styleText),
                const SizedBox(height: 8),
                Text('No Ortu : ${_cUser.user.no_ortu ?? ''}',
                    style: styleText),
                const SizedBox(height: 30),
              ],
            ),
          ),
          ListTile(
            tileColor: Asset.colorBlue,
            title: Text(
              'Data Pengenal',
              style: GoogleFonts.getFont('Kanit',
                  fontSize: 20,
                  color: const Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Text('Tanda Pengenal: ${_cUser.user.tanda_pengenal ?? ''}',
                    style: styleText),
                const SizedBox(height: 8),
                Text('No Pengenal : ${_cUser.user.no_pengenal ?? ''}',
                    style: styleText),
                const SizedBox(height: 8),
                Text('Email : ${_cUser.user.email ?? ''}', style: styleText),
                const SizedBox(height: 8),
                Text('No Handphone : ${_cUser.user.no_wa ?? ''}',
                    style: styleText),
                const SizedBox(height: 30),
              ],
            ),
          ),
          ListTile(
            tileColor: Asset.colorBlue,
            title: Text(
              'Data Tabungan',
              style: GoogleFonts.getFont('Kanit',
                  fontSize: 20,
                  color: const Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Text('Kelas : ${_cUser.user.kelas ?? ''}', style: styleText),
                const SizedBox(height: 8),
                Text(
                    'Saldo : ${CurrencyFormat.convertToIdr(_cUser.user.saldo, decimalDigit)}',
                    style: styleText),
                const SizedBox(height: 8),
                Text(
                    'Transaksi Terakhir : ${_cUser.user.transaksi_terakhir ?? ''}',
                    style: styleText),
                const SizedBox(height: 30),
              ],
            ),
          ),
          ListTile(
            tileColor: Asset.colorBlue,
            title: Text(
              'Akun Tabungan',
              style: GoogleFonts.getFont('Kanit',
                  fontSize: 20,
                  color: const Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Text('ID Tabungan : ${_cUser.user.id_tabungan ?? ''}',
                    style: styleText),
                const SizedBox(height: 8),
                Text('Username : ${_cUser.user.username ?? ''}',
                    style: styleText),
                const SizedBox(height: 8),
                Text('Password : ${_cUser.user.password2 ?? ''}',
                    style: styleText),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
