// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/event/event_db.dart';
import 'package:tabungan/event/event_pref.dart';
import 'package:tabungan/model/user.dart';
import 'package:tabungan/model/transfer.dart';
import 'package:tabungan/controller/c_user.dart';
import 'package:tabungan/page/detail_transfer.dart';
import 'package:intl/intl.dart';
import 'package:tabungan/controller/fungsi.dart';

class DaftarTransfer extends StatefulWidget {
  const DaftarTransfer({super.key});

  @override
  _DaftarTransferState createState() => _DaftarTransferState();
}

class _DaftarTransferState extends State<DaftarTransfer> {
  final CUser _cUser = Get.put(CUser());
  List<Transfer> _listTransfer = [];

  void getTransfer() async {
    //_listTabungan = await EventDB.getTabungan('202112010');
    _listTransfer = await EventDB.getTransfer(_cUser.user.id_tabungan ?? '');
    setState(() {});
  }

  @override
  void initState() {
    getTransfer();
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
          'Transaksi Transfer Terkirim',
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
            _listTransfer.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsets.only(
                      bottom: 70,
                    ),
                    itemCount: _listTransfer.length,
                    itemBuilder: (context, index) {
                      Transfer transfer = _listTransfer[index];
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
                              color: Colors.purple,
                            ),
                          ),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Text('${transfer.no_transfer}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.purple)),
                              const SizedBox(height: 35),
                            ],
                          ),
                          subtitle: Text(
                              'Nominal : ${CurrencyFormat.convertToIdr(transfer.nominal, decimalDigit)}',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          trailing: Text(
                              DateFormat("d MMMM yyyy", "id_ID")
                                  .format(transfer.tanggal),
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          onTap: () {
                            Get.to(() => DetailTransfer(transfer: transfer));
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
      getTransfer();
    });
  }
}
