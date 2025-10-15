// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/controller/c_user.dart';

class AkunTabungan extends StatefulWidget {
  const AkunTabungan({super.key});

  @override
  _AkunTabunganState createState() => _AkunTabunganState();
}

class _AkunTabunganState extends State<AkunTabungan> {
  final _formKey = GlobalKey<FormState>();
  final _controllerNama = TextEditingController();
  final _controllerPassword = TextEditingController();
  final _controllerUsername = TextEditingController();

  final CUser _cUser = Get.put(CUser());

  @override
  void initState() {
    if (_cUser.user.id_tabungan != null) {
      _controllerNama.text = '${_cUser.user.nama}';
      _controllerUsername.text = '${_cUser.user.username}';
      _controllerPassword.text = '${_cUser.user.password2}';
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        titleSpacing: 0,
        title: const Text(
          'Akun Tabungan',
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
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              enabled: false,
              validator: (value) => value == '' ? 'Tidak Boleh Kosong' : null,
              controller: _controllerNama,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Nama Lengkap',
                labelStyle: const TextStyle(
                  color: Colors.grey,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.grey,
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                ),
                prefixIcon: const Icon(
                  Icons.account_circle,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              enabled: false,
              validator: (value) => value == '' ? 'Tidak Boleh Kosong' : null,
              controller: _controllerUsername,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Username',
                labelStyle: const TextStyle(
                  color: Colors.grey,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.grey,
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                ),
                prefixIcon: const Icon(
                  Icons.verified_user_outlined,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              enabled: false,
              validator: (value) => value == '' ? 'Tidak Boleh Kosong' : null,
              controller: _controllerPassword,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Password',
                labelStyle: const TextStyle(
                  color: Colors.grey,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.grey,
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                ),
                prefixIcon: const Icon(
                  Icons.vpn_key,
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
