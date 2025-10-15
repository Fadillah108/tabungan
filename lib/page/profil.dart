// ignore_for_file: library_private_types_in_public_api

import 'package:tabungan/model/tabungan2.dart';
import 'package:tabungan/page/kartu.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/event/event_db.dart';
import 'package:tabungan/event/event_pref.dart';
import 'package:tabungan/model/user.dart';
import 'package:tabungan/controller/c_user.dart';
import 'package:tabungan/controller/fungsi.dart';
import 'package:tabungan/page/updateprofil.dart';
import 'package:tabungan/page/updatebiodata.dart';
import 'package:tabungan/page/updatefoto.dart';
import 'package:tabungan/page/biodata.dart';
import 'package:tabungan/page/list_tabungan.dart';
import 'package:tabungan/page/list_transfer.dart';
import 'package:tabungan/login2.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:from_css_color/from_css_color.dart';

class Profil extends StatefulWidget {
  const Profil({super.key});

  @override
  _ProfilState createState() => _ProfilState();
}

class _ProfilState extends State<Profil> {
  final CUser _cUser = Get.put(CUser());
  List<Tabungan2> _listTabungan = [];

  void getTabungan() async {
    _listTabungan =
        await EventDB.getjumTabunganall(_cUser.user.id_tabungan ?? '');
    setState(() {});
  }

  @override
  void initState() {
    getTabungan();
    super.initState();
  }

  void getUser() async {
    User? user = await EventPref.getUser();
    if (user != null) {
      _cUser.setUser(user);
    }
  }

  int decimalDigit = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Asset.colorBlue,
      appBar: AppBar(
        centerTitle: true,
        titleSpacing: 0,
        title: const Text(
          'Profil Siswa',
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white), // Ubah warna ikon
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[Asset.colorPrimaryDark, Asset.colorBlue])),
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
              EventPref.clear();
              Get.offAll(const Login2());
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: refreshData,
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: <Widget>[
                  Container(
                    height: 10 * 10,
                    width: 10 * 10,
                    margin: const EdgeInsets.only(top: 10 * 3),
                    child: GestureDetector(
                      onTap: () {
                        // Get.to(() => UpdateProfil());
                        Get.to(() => const UpdateFoto());
                      },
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
                                border:
                                    Border.all(width: 5, color: Colors.white),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Container(
                              height: 10 * 2.5,
                              width: 10 * 2.5,
                              decoration: BoxDecoration(
                                color: Asset.colorGreen,
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                heightFactor: 10 * 1.5,
                                widthFactor: 10 * 1.5,
                                child: Icon(
                                  LineAwesomeIcons.pen_solid,
                                  color: Colors.white,
                                  size: 15,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10 * 2),
                  Text(
                    _cUser.user.nama ?? '',
                    style: GoogleFonts.getFont('Secular One',
                        fontSize: 20,
                        color: const Color.fromARGB(255, 255, 255, 255)),
                  ),
                  const SizedBox(height: 5 * 2),
                  Container(
                    height: 10 * 4,
                    width: 10 * 20,
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Asset.colorAccent, Asset.colorGreen],
                          begin: FractionalOffset.topLeft,
                          end: FractionalOffset.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(25)),
                    child: Center(
                      child: InkWell(
                        onTap: () {
                          //Get.to(Biodata());
                          Get.to(() => const UpdateBiodata());
                        },
                        child: Text(
                          'Ubah Biodata',
                          style: GoogleFonts.getFont('Secular One',
                              fontSize: 15,
                              color: const Color.fromARGB(255, 255, 255, 255)),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 10, right: 10, top: 10),
                    child: Card(
                      color: Colors.white,
                      margin: const EdgeInsets.all(1),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      elevation: 5,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          _listTabungan.isNotEmpty
                              ? ListView.builder(
                                  scrollDirection: Axis.vertical,
                                  shrinkWrap: true,
                                  itemCount: _listTabungan.length,
                                  itemBuilder: (context, index) {
                                    Tabungan2 tabungan2 = _listTabungan[index];
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: <Widget>[
                                        Container(
                                          height: 10,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: <Widget>[
                                            Material(
                                              color:
                                                  Colors.white, // button color
                                              child: GestureDetector(
                                                child: const Column(
                                                  children: <Widget>[
                                                    Icon(
                                                      Icons.arrow_circle_up,
                                                      size: 40,
                                                      color: Colors.green,
                                                    ), // icon
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Material(
                                              color: Colors.white, // button c
                                              child: Column(
                                                children: <Widget>[
                                                  Text(
                                                    "Uang Masuk",
                                                    style: GoogleFonts.getFont(
                                                        'Secular One',
                                                        fontSize: 13,
                                                        color: Colors.grey),
                                                  ), // text
                                                  Text(
                                                    CurrencyFormat.convertToIdr(
                                                        tabungan2.nominal_m ??
                                                            '0',
                                                        decimalDigit),
                                                    style: GoogleFonts.getFont(
                                                        'Secular One',
                                                        fontSize: 15,
                                                        color: Colors.green),
                                                  ), // text
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 15),
                                            Container(
                                              height: 40,
                                              width: 2,
                                              decoration: const BoxDecoration(
                                                color: Colors.grey,
                                              ),
                                            ),
                                            const SizedBox(width: 15),
                                            Material(
                                              color:
                                                  Colors.white, // button color
                                              child: GestureDetector(
                                                child: const Column(
                                                  children: <Widget>[
                                                    Icon(
                                                      Icons.arrow_circle_down,
                                                      size: 40,
                                                      color: Colors.red,
                                                    ), // icon
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Material(
                                              color: Colors.white, // button co
                                              child: Column(
                                                children: <Widget>[
                                                  Text(
                                                    "Uang Keluar",
                                                    style: GoogleFonts.getFont(
                                                        'Secular One',
                                                        fontSize: 13,
                                                        color: Colors.grey),
                                                  ), // text
                                                  Text(
                                                    CurrencyFormat.convertToIdr(
                                                        tabungan2.nominal_k ??
                                                            '0',
                                                        decimalDigit),
                                                    style: GoogleFonts.getFont(
                                                        'Secular One',
                                                        fontSize: 15,
                                                        color: Colors.red),
                                                  ), // text
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        Container(
                                          height: 10,
                                        ),
                                      ],
                                    );
                                  },
                                )
                              : const Center(
                                  child: Text(''),
                                ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5 * 5),
            Container(
              height: 460,
              margin: const EdgeInsets.all(0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(60.0),
                    topRight: Radius.circular(60.0)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: ListView(
                  //Jika tidak menyetel properti shrinkWrap, ListView akan sebesar induknya.
                  //Jika menyetelnya ke true, maka besarnya akan menyesuaikan dengan ukuran content di dalamnya
                  shrinkWrap: true,

                  //membuat widget tidak dapat discroll sendiri
                  //scrolling mengikuti parent
                  physics: const NeverScrollableScrollPhysics(),

                  children: [
                    const SizedBox(height: 10 * 5),
                    Ink(
                      child: Container(
                        decoration: BoxDecoration(
                            color: fromCssColor('#f2f6fa'),
                            borderRadius: BorderRadius.circular(25)),
                        child: ListTile(
                          leading: const Icon(
                            LineAwesomeIcons.credit_card,
                            color: Colors.black,
                          ),
                          title: Text("ID ${_cUser.user.id_tabungan ?? ''}",
                              style: GoogleFonts.getFont('Kanit',
                                  fontSize: 18,
                                  color: const Color.fromARGB(255, 0, 0, 0))),
                          //subtitle: Text("deskripsi pertama"),
                          trailing: const Icon(
                            Icons.navigate_next,
                            color: Colors.black,
                          ),
                          onTap: () {
                            Get.to(() => const KartuTabungan());
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 2 * 5),
                    Ink(
                      child: Container(
                        decoration: BoxDecoration(
                            color: fromCssColor('#f2f6fa'),
                            borderRadius: BorderRadius.circular(25)),
                        child: ListTile(
                          leading: const Icon(
                            LineAwesomeIcons.user_shield_solid,
                            color: Colors.black,
                          ),
                          title: Text("Akun",
                              style: GoogleFonts.getFont('Kanit',
                                  fontSize: 18,
                                  color: const Color.fromARGB(255, 0, 0, 0))),
                          //subtitle: Text("deskripsi pertama"),
                          trailing: const Icon(
                            Icons.navigate_next,
                            color: Colors.black,
                          ),
                          onTap: () {
                            // Get.to(UpdateProfil());
                            Get.to(() => const UpdateProfil());
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 2 * 5),
                    Ink(
                      child: Container(
                        decoration: BoxDecoration(
                            color: fromCssColor('#f2f6fa'),
                            borderRadius: BorderRadius.circular(25)),
                        child: ListTile(
                          leading: const Icon(
                            LineAwesomeIcons.user,
                            color: Colors.black,
                          ),
                          title: Text("Biodata",
                              style: GoogleFonts.getFont('Kanit',
                                  fontSize: 18,
                                  color: const Color.fromARGB(255, 0, 0, 0))),
                          //subtitle: Text("deskripsi pertama"),
                          trailing: const Icon(
                            Icons.navigate_next,
                            color: Colors.black,
                          ),
                          onTap: () {
                            //Get.to(Biodata());
                            Get.to(() => const Biodata());
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 2 * 5),
                    Ink(
                      child: Container(
                        decoration: BoxDecoration(
                            color: fromCssColor('#f2f6fa'),
                            borderRadius: BorderRadius.circular(25)),
                        child: ListTile(
                          leading: const Icon(
                            LineAwesomeIcons.money_bill_alt_solid,
                            color: Colors.black,
                          ),
                          title: Text("History Transfer",
                              style: GoogleFonts.getFont('Kanit',
                                  fontSize: 18,
                                  color: const Color.fromARGB(255, 0, 0, 0))),
                          //subtitle: Text("deskripsi pertama"),
                          trailing: const Icon(
                            Icons.navigate_next,
                            color: Colors.black,
                          ),
                          onTap: () {
                            //Get.to(DaftarTabungan());
                            Get.to(() => const DaftarTransfer());
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 2 * 5),
                    Ink(
                      child: Container(
                        decoration: BoxDecoration(
                            color: fromCssColor('#f2f6fa'),
                            borderRadius: BorderRadius.circular(25)),
                        child: ListTile(
                          leading: const Icon(
                            LineAwesomeIcons.history_solid,
                            color: Colors.black,
                          ),
                          title: Text("History Transaksi",
                              style: GoogleFonts.getFont('Kanit',
                                  fontSize: 18,
                                  color: const Color.fromARGB(255, 0, 0, 0))),
                          //subtitle: Text("deskripsi pertama"),
                          trailing: const Icon(
                            Icons.navigate_next,
                            color: Colors.black,
                          ),
                          onTap: () {
                            //Get.to(DaftarTabungan());
                            Get.to(() => const DaftarTabungan());
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 2 * 5),
                    Ink(
                      child: Container(
                        decoration: BoxDecoration(
                            color: fromCssColor('#f2f6fa'),
                            borderRadius: BorderRadius.circular(25)),
                        child: ListTile(
                          leading: const Icon(
                            LineAwesomeIcons.sign_out_alt_solid,
                            color: Colors.black,
                          ),
                          title: Text("Logout",
                              style: GoogleFonts.getFont('Kanit',
                                  fontSize: 18,
                                  color: const Color.fromARGB(255, 0, 0, 0))),
                          //subtitle: Text("deskripsi pertama"),
                          trailing: const Icon(
                            Icons.navigate_next,
                            color: Colors.black,
                          ),
                          onTap: () {
                            EventPref.clear();
                            Get.offAll(const Login2());
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 5 * 5),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future refreshData() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      getUser();
      getTabungan();
    });
  }
}
