// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/event/event_db.dart';
import 'package:tabungan/event/event_pref.dart';
import 'package:tabungan/model/user.dart';
import 'package:tabungan/model/tabungan.dart';
import 'package:tabungan/controller/c_user.dart';
import 'package:tabungan/page/detail_tabungan.dart';
import 'package:intl/intl.dart';
import 'package:tabungan/controller/fungsi.dart';

class DaftarTabunganToday extends StatefulWidget {
  const DaftarTabunganToday({super.key});

  @override
  _DaftarTabunganTodayState createState() => _DaftarTabunganTodayState();
}

class _DaftarTabunganTodayState extends State<DaftarTabunganToday> {
  final CUser _cUser = Get.put(CUser());
  List<Tabungan> _listTabungantoday = [];

  void getTabungantoday() async {
    //_listTabungan = await EventDB.getTabungan('202112010');
    _listTabungantoday =
        await EventDB.getTabungantoday(_cUser.user.id_tabungan ?? '');
    setState(() {});
  }

  @override
  void initState() {
    getTabungantoday();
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
      appBar: AppBar(
        centerTitle: true,
        titleSpacing: 0,
        title: const Text(
          'Transaksi Hari Ini',
          style: TextStyle(fontSize: 20, color: Colors.white),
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
            _listTabungantoday.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsets.only(
                      bottom: 70,
                    ),
                    itemCount: _listTabungantoday.length,
                    itemBuilder: (context, index) {
                      Tabungan tabungan = _listTabungantoday[index];
                      if (tabungan.kegiatan == "Tabungan Masuk") {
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
                              children: <Widget>[
                                Text(tabungan.kegiatan,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green)),
                                const SizedBox(height: 35),
                              ],
                            ),
                            subtitle: Text(
                                'Saldo Masuk : ${CurrencyFormat.convertToIdr(tabungan.nominal_m, decimalDigit)}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            trailing: Text(
                                DateFormat("d MMMM yyyy", "id_ID")
                                    .format(tabungan.tanggal),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            onTap: () {
                              Get.to(() => DetailTabungan(tabungan: tabungan));
                            },
                          ),
                        );
                      } else if (tabungan.kegiatan == "Tabungan Keluar") {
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
                              children: <Widget>[
                                Text(tabungan.kegiatan,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red)),
                                const SizedBox(height: 35),
                              ],
                            ),
                            subtitle: Text(
                                'Saldo Keluar : ${CurrencyFormat.convertToIdr(tabungan.nominal_k, decimalDigit)}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            trailing: Text(
                                DateFormat("d MMMM yyyy", "id_ID")
                                    .format(tabungan.tanggal),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            onTap: () {
                              Get.to(() => DetailTabungan(tabungan: tabungan));
                            },
                          ),
                        );
                      } else if (tabungan.kegiatan == "Transfer Masuk") {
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
                                color: Colors.blue,
                              ),
                            ),
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(tabungan.kegiatan,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue)),
                                const SizedBox(height: 35),
                              ],
                            ),
                            subtitle: Text(
                                'Saldo Masuk : ${CurrencyFormat.convertToIdr(tabungan.nominal_m, decimalDigit)}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            trailing: Text(
                                DateFormat("d MMMM yyyy", "id_ID")
                                    .format(tabungan.tanggal),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            onTap: () {
                              Get.to(() => DetailTabungan(tabungan: tabungan));
                            },
                          ),
                        );
                      }
                      {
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
                                color: Colors.orange,
                              ),
                            ),
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(tabungan.kegiatan,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.orange)),
                                const SizedBox(height: 35),
                              ],
                            ),
                            subtitle: Text(
                                'Saldo Keluar : ${CurrencyFormat.convertToIdr(tabungan.nominal_k, decimalDigit)}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            trailing: Text(
                                DateFormat("d MMMM yyyy", "id_ID")
                                    .format(tabungan.tanggal),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            onTap: () {
                              Get.to(() => DetailTabungan(tabungan: tabungan));
                            },
                          ),
                        );
                      }
                    },
                  )
                : const Center(child: Text('Belum ada transaksi hari ini')),
          ],
        ),
      ),
    );
  }

  Future refreshData() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      getTabungantoday();
    });
  }
}
