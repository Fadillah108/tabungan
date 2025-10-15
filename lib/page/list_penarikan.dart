// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/event/event_db.dart';
import 'package:tabungan/event/event_pref.dart';
import 'package:tabungan/model/user.dart';
import 'package:tabungan/model/penarikan.dart';
import 'package:tabungan/controller/c_user.dart';
import 'package:tabungan/page/detail_penarikan.dart';
import 'package:intl/intl.dart';
import 'package:tabungan/controller/fungsi.dart';

class DaftarPenarikan extends StatefulWidget {
  const DaftarPenarikan({super.key});

  @override
  _DaftarPenarikanState createState() => _DaftarPenarikanState();
}

class _DaftarPenarikanState extends State<DaftarPenarikan> {
  final CUser _cUser = Get.put(CUser());
  List<Penarikan> _listPenarikan = [];

  void getPenarikans() async {
    //_listTabungan = await EventDB.getTabungan('202112010');
    _listPenarikan = await EventDB.getPenarikan(_cUser.user.id_tabungan ?? '');
    setState(() {});
  }

  void getUser() async {
    User? user = await EventPref.getUser();
    if (user != null) {
      _cUser.setUser(user);
    }
  }

  @override
  void initState() {
    getPenarikans();
    super.initState();
  }

  int decimalDigit = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        titleSpacing: 0,
        title: const Text(
          'Transaksi Penarikan Tabungan',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[Asset.colorGreen, Asset.colorBlue])),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: refreshData,
        child: Stack(
          children: [
            _listPenarikan.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsets.only(
                      bottom: 70,
                    ),
                    itemCount: _listPenarikan.length,
                    itemBuilder: (context, index) {
                      Penarikan penarikan = _listPenarikan[index];

                      return Card(
                        margin: const EdgeInsets.only(
                            top: 10.0, left: 10.0, right: 10.0),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(0)),
                        elevation: 8,
                        child: ListTile(
                          minLeadingWidth: 5,
                          leading: Container(
                            height: 55,
                            width: 3,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                            ),
                          ),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${penarikan.no_keluar}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red)),
                              const SizedBox(height: 35),
                            ],
                          ),
                          subtitle: Text(
                              'Saldo Keluar : ${CurrencyFormat.convertToIdr(penarikan.jumlah, decimalDigit)}',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          trailing: Text(
                              DateFormat("d MMMM yyyy", "id_ID")
                                  .format(penarikan.tanggal),
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          onTap: () {
                            Get.to(() => DetailPenarikan(penarikan: penarikan));
                          },
                        ),
                      );
                    },
                  )
                : const Center(
                    child: CircularProgressIndicator(
                      backgroundColor: Colors.white,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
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
      getPenarikans();
    });
  }
}
