// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:tabungan/page/dashboard_new.dart' as dashboard_new;
import 'package:tabungan/page/list_tabungan.dart';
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
    {
      'title': 'Lainnya',
      'view': const dashboard_new.Dashboard()
    }, // Temporary - will be chat/more page
    {'title': 'Riwayat', 'view': const DaftarTabungan()},
    {'title': 'Beranda', 'view': const dashboard_new.Dashboard()},
    {'title': 'Tabungan', 'view': const AddTransfer()},
    {'title': 'Profil', 'view': const Profil()},
  ];

  // void getUser() async {
  //   User? user = await EventPref.getUser();
  //   if (user != null) {
  //     _cUser.setUser(user);
  //   }
  // }

  void _onItemTapped(int index) {
    setState(() {
      _index = index;
    });
  }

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
          bottomNavigationBar: CurvedNavigationBar(
            color: const Color(0xFFFF4C00),
            buttonBackgroundColor: const Color(0xFFFF4C00),
            backgroundColor: Colors.white,
            height: 50,
            animationCurve: Curves.easeInOut,
            index: 2, // Start at Beranda (center)
            items: const <Widget>[
              Icon(
                Icons.chat_bubble_outline,
                size: 18,
                color: Colors.white,
              ),
              Icon(
                LineAwesomeIcons.history_solid,
                size: 18,
                color: Colors.white,
              ),
              Icon(
                Icons.home,
                size: 22,
                color: Colors.white,
              ),
              Icon(
                Icons.credit_card,
                size: 18,
                color: Colors.white,
              ),
              Icon(
                Icons.person_outline,
                size: 18,
                color: Colors.white,
              ),
            ],
            animationDuration: const Duration(milliseconds: 600),
            onTap: _onItemTapped,
          ),
        ));
  }
}
