// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/event/event_db.dart';
import 'package:tabungan/event/event_pref.dart';
import 'package:tabungan/model/user.dart';
import 'package:tabungan/model/masuk.dart';
import 'package:tabungan/controller/c_user.dart';
import 'package:tabungan/page/detail_masuk.dart';
import 'package:intl/intl.dart';
import 'package:tabungan/controller/fungsi.dart';

class DaftarSetoran extends StatefulWidget {
  const DaftarSetoran({super.key});

  @override
  _DaftarSetoranState createState() => _DaftarSetoranState();
}

class _DaftarSetoranState extends State<DaftarSetoran> {
  final CUser _cUser = Get.put(CUser());
  List<Masuk> _listMasuk = [];

  void getSetorans() async {
    //_listTabungan = await EventDB.getTabungan('202112010');
    _listMasuk = await EventDB.getSetoran(_cUser.user.id_tabungan ?? '');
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
    getSetorans();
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
          'Transaksi Tabungan Masuk',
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
            _listMasuk.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsets.only(
                      bottom: 70,
                    ),
                    itemCount: _listMasuk.length,
                    itemBuilder: (context, index) {
                      Masuk masuk = _listMasuk[index];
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
                              color: Colors.green,
                            ),
                          ),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${masuk.no_masuk} ',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green)),
                              const SizedBox(height: 35),
                            ],
                          ),
                          subtitle: Text(
                              'Saldo Masuk : ${CurrencyFormat.convertToIdr(masuk.jumlah, decimalDigit)}',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          trailing: Text(
                              DateFormat("d MMMM yyyy", "id_ID")
                                  .format(masuk.tanggal),
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          onTap: () {
                            Get.to(() => DetailMasuk(masuk: masuk));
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
      getSetorans();
    });
  }
}
