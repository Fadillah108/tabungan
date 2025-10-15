// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
//import 'package:get/route_manager.dart';
//import 'package:tabungan/event/event_db.dart';
import 'package:tabungan/page/dashboard.dart';
import 'package:tabungan/page/list_tabungan.dart';
import 'package:tabungan/page/list_transfer.dart';
import 'package:tabungan/page/profil.dart';
import 'package:tabungan/page/add_transfer.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

class Beranda extends StatefulWidget {
  const Beranda({super.key});

  @override
  _BerandaState createState() => _BerandaState();
}

class _BerandaState extends State<Beranda> {
  //CUser _cUser = Get.put(CUser());
  int _index = 0;

  final List<Map> _fragment = [
    {'title': 'Dashboard', 'view': const Dashboard()},
    {'title': 'History', 'view': const DaftarTabungan()},
    {'title': 'Transfer', 'view': const AddTransfer()},
    {'title': 'History', 'view': const DaftarTransfer()},
    {'title': 'Profil', 'view': const Profil()},
  ];

  // void getUser() async {
  //   User? user = await EventPref.getUser();
  //   if (user != null) {
  //     _cUser.setUser(user);
  //   }
  // }

  // void _onItemTapped(int index) {
  //   setState(() {
  //     _index = index;
  //   });
  // }

  // @override
  // void initState() {
  //   getUser();
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        top: false,
        child: Scaffold(
          // appBar: AppBar(
          //   centerTitle: true,
          //   titleSpacing: 0,
          //   title: Text(_fragment[_index]['title']),
          //   flexibleSpace: Container(
          //     decoration: BoxDecoration(
          //         gradient: LinearGradient(
          //             begin: Alignment.topLeft,
          //             end: Alignment.bottomRight,
          //             colors: <Color>[Asset.colorGreen, Asset.colorBlue])),
          //   ),
          //   actions: <Widget>[
          //     IconButton(
          //       icon: Icon(Icons.exit_to_app),
          //       onPressed: () {
          //         EventPref.clear();
          //         Get.offAll(Login());
          //       },
          //     ),
          //   ],
          // ),
          body: _fragment[_index]['view'],
          bottomNavigationBar: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (int newIndex) {
              setState(() {
                _index = newIndex;
              });
            },
            height: 60,
            backgroundColor: Colors.white,
            destinations: const [
              NavigationDestination(
                selectedIcon: Icon(Icons.home, color: Colors.blue),
                icon: Icon(Icons.home_outlined, color: Colors.grey),
                label: 'Home',
              ),
              NavigationDestination(
                selectedIcon: Icon(Icons.history, color: Colors.blue),
                icon: Icon(Icons.history_outlined, color: Colors.grey),
                label: 'Histori',
              ),
              NavigationDestination(
                selectedIcon: Icon(Icons.qr_code_scanner, color: Colors.blue),
                icon: Icon(Icons.qr_code, color: Colors.grey),
                label: 'Transfer',
              ),
              NavigationDestination(
                selectedIcon: Icon(LineAwesomeIcons.money_bill_alt_solid,
                    color: Colors.blue),
                icon: Icon(LineAwesomeIcons.money_bill_alt_solid,
                    color: Colors.grey),
                label: 'Transfer',
              ),
              NavigationDestination(
                selectedIcon: Icon(Icons.lock, color: Colors.blue),
                icon: Icon(Icons.lock_outline, color: Colors.grey),
                label: 'Profil',
              ),
            ],
          ),
        ));
  }
}
       