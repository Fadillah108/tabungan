// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/event/event_db.dart';
import 'package:tabungan/controller/c_user.dart';

class UpdateProfil extends StatefulWidget {
  const UpdateProfil({super.key});

  @override
  _UpdateProfilState createState() => _UpdateProfilState();
}

class _UpdateProfilState extends State<UpdateProfil> {
  final _formKey = GlobalKey<FormState>();
  final _controllerPassword = TextEditingController();
  final _controllerUsername = TextEditingController();

  final CUser _cUser = Get.put(CUser());

  @override
  void initState() {
    if (_cUser.user.id_tabungan != null) {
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
          'Ubah Akun',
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
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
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
                  Icons.account_circle,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 5),
            const Text('* Username Tidak Bisa diubah',
                style: TextStyle(color: Colors.red, fontSize: 10)),
            const SizedBox(height: 20),
            TextFormField(
              validator: (value) => value == '' ? 'Tidak Boleh Kosong' : null,
              controller: _controllerPassword,
              obscureText: true,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Password',
                labelStyle: const TextStyle(
                  color: Colors.purple,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.purple,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.purple,
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.purple,
                    width: 1,
                  ),
                ),
                prefixIcon: const Icon(
                  Icons.vpn_key,
                  color: Colors.purple,
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text('* Setelah di Simpan akan otomatis Logout',
                style: TextStyle(color: Colors.red)),
            const SizedBox(height: 30),
            Container(
              margin: const EdgeInsets.all(0),
              width: 100,
              height: 50,
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Asset.colorGreen, Asset.colorBlue],
                    begin: FractionalOffset.topLeft,
                    end: FractionalOffset.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25)),
              child: TextButton(
                child: const Padding(
                  padding: EdgeInsets.only(
                    top: 5,
                    bottom: 5,
                  ),
                  child: Text("SIMPAN",
                      style: TextStyle(color: Colors.white, fontSize: 17)),
                ),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    EventDB.updateUser(
                      '${_cUser.user.id_tabungan}',
                      _controllerUsername.text,
                      _controllerPassword.text,
                      'siswa',
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
