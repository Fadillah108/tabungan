// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/event/event_db.dart';
import 'package:tabungan/controller/c_user.dart';

class UpdateBiodata extends StatefulWidget {
  const UpdateBiodata({super.key});

  @override
  _UpdateBiodataState createState() => _UpdateBiodataState();
}

class _UpdateBiodataState extends State<UpdateBiodata> {
  final _formKey = GlobalKey<FormState>();
  final _controllerNama = TextEditingController();
  final _controllerJk = TextEditingController();
  final _controllerTanggal = TextEditingController();
  final _controllerTempat = TextEditingController();
  final _controllerAlamat = TextEditingController();
  final _controllerNohp = TextEditingController();
  final _controllerKelas = TextEditingController();
  final _controllerTanda = TextEditingController();
  final _controllerNo = TextEditingController();
  final _controllerEmail = TextEditingController();
  final _controllerIbu = TextEditingController();
  final _controllerAyah = TextEditingController();
  final _controllerNoOrtu = TextEditingController();

  final CUser _cUser = Get.put(CUser());

  @override
  void initState() {
    if (_cUser.user.id_tabungan != null) {
      _controllerNama.text = '${_cUser.user.nama}';
      _controllerJk.text = '${_cUser.user.jk}';
      _controllerTanggal.text = '${_cUser.user.tanggal_lahir}';
      _controllerTempat.text = '${_cUser.user.tempat_lahir}';
      _controllerAlamat.text = '${_cUser.user.alamat}';
      _controllerNohp.text = '${_cUser.user.no_wa}';
      _controllerKelas.text = '${_cUser.user.kelas}';
      _controllerTanda.text = '${_cUser.user.tanda_pengenal}';
      _controllerNo.text = '${_cUser.user.no_pengenal}';
      _controllerEmail.text = '${_cUser.user.email}';
      _controllerIbu.text = '${_cUser.user.nama_ibu}';
      _controllerAyah.text = '${_cUser.user.nama_ayah}';
      _controllerNoOrtu.text = '${_cUser.user.no_ortu}';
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
          'Ubah Biodata',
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
            Center(
              child: Stack(
                children: <Widget>[
                  CircleAvatar(
                    radius: 10 * 5,
                    backgroundImage: NetworkImage(
                      "https://tabungan.boash.sch.id/assets/images/${_cUser.user.foto ?? ''}",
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
            TextFormField(
              enabled: false,
              validator: (value) =>
                  value == '' ? 'Nama Tidak Boleh Kosong' : null,
              controller: _controllerNama,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Nama Lengkap',
                labelStyle: TextStyle(
                  color: Asset.colorBlue,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.white,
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
            const Text('* Ubah Nama di Petugas Tabungan',
                style: TextStyle(color: Colors.red, fontSize: 10)),
            const SizedBox(height: 20),
            TextFormField(
              enabled: false,
              validator: (value) => value == '' ? 'Tidak Boleh Kosong' : null,
              controller: _controllerJk,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Jenis Kelamin',
                labelStyle: const TextStyle(
                  color: Colors.grey,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.white,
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
                  Icons.transgender,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 5),
            const Text('* Jenis Kelamin Tidak Bisa diubah',
                style: TextStyle(color: Colors.red, fontSize: 10)),
            const SizedBox(height: 20),
            TextFormField(
              enabled: false,
              validator: (value) => value == '' ? 'Tidak Boleh Kosong' : null,
              controller: _controllerTanggal,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Tanggal Lahir',
                labelStyle: const TextStyle(
                  color: Colors.grey,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.white,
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
                  Icons.date_range,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 5),
            const Text('* Tanggal Lahir Tidak Bisa diubah',
                style: TextStyle(color: Colors.red, fontSize: 10)),
            const SizedBox(height: 20),
            TextFormField(
              enabled: false,
              validator: (value) =>
                  value == '' ? 'Tempat Lahir Tidak Boleh Kosong' : null,
              controller: _controllerTempat,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Tempat Lahir',
                labelStyle: const TextStyle(
                  color: Colors.grey,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.white,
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
                  Icons.location_city,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 5),
            const Text('* Tempat Lahir Tidak Bisa diubah',
                style: TextStyle(color: Colors.red, fontSize: 10)),
            const SizedBox(height: 20),
            TextFormField(
              validator: (value) =>
                  value == '' ? 'Alamat Tidak Boleh Kosong' : null,
              controller: _controllerAlamat,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Alamat Lengkap',
                labelStyle: TextStyle(
                  color: Asset.colorBlue,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.white,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Asset.colorBlue,
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Asset.colorBlue,
                    width: 1,
                  ),
                ),
                prefixIcon: Icon(
                  Icons.home,
                  color: Asset.colorBlue,
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              validator: (value) => value == '' ? 'Tidak Boleh Kosong' : null,
              controller: _controllerNohp,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'No Whatsapp',
                labelStyle: TextStyle(
                  color: Asset.colorBlue,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.white,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Asset.colorBlue,
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Asset.colorBlue,
                    width: 1,
                  ),
                ),
                prefixIcon: Icon(
                  Icons.phone,
                  color: Asset.colorBlue,
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              enabled: false,
              validator: (value) => value == '' ? 'Tidak Boleh Kosong' : null,
              controller: _controllerKelas,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Kelas',
                labelStyle: const TextStyle(
                  color: Colors.grey,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.white,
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
                  Icons.home_work,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 5),
            const Text('* Kelas Tidak Bisa diubah',
                style: TextStyle(color: Colors.red, fontSize: 10)),
            const SizedBox(height: 20),
            TextFormField(
              enabled: false,
              validator: (value) => value == '' ? 'Tidak Boleh Kosong' : null,
              controller: _controllerTanda,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Tanda Pengenal',
                labelStyle: const TextStyle(
                  color: Colors.grey,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.white,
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
                  Icons.add_card,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 5),
            const Text('* Jenis Tanda Pengenal Tidak Bisa diubah',
                style: TextStyle(color: Colors.red, fontSize: 10)),
            const SizedBox(height: 20),
            TextFormField(
              enabled: false,
              validator: (value) => value == '' ? 'Tidak Boleh Kosong' : null,
              controller: _controllerNo,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'No Pengenal',
                labelStyle: const TextStyle(
                  color: Colors.grey,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.white,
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
                  Icons.credit_score,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 5),
            const Text('* No Pengenal Tidak Bisa diubah',
                style: TextStyle(color: Colors.red, fontSize: 10)),
            const SizedBox(height: 20),
            TextFormField(
              validator: (value) =>
                  GetUtils.isEmail(value!) ? null : 'Email Tidak Valid',
              controller: _controllerEmail,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Email Aktif',
                labelStyle: TextStyle(
                  color: Asset.colorBlue,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.white,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Asset.colorBlue,
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Asset.colorBlue,
                    width: 1,
                  ),
                ),
                prefixIcon: Icon(
                  Icons.email_outlined,
                  color: Asset.colorBlue,
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              validator: (value) => value == '' ? 'Tidak Boleh Kosong' : null,
              controller: _controllerIbu,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Nama Ibu',
                labelStyle: TextStyle(
                  color: Asset.colorBlue,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.white,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Asset.colorBlue,
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Asset.colorBlue,
                    width: 1,
                  ),
                ),
                prefixIcon: Icon(
                  Icons.woman_outlined,
                  color: Asset.colorBlue,
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              validator: (value) => value == '' ? 'Tidak Boleh Kosong' : null,
              controller: _controllerAyah,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'Nama Ayah',
                labelStyle: TextStyle(
                  color: Asset.colorBlue,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.white,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Asset.colorBlue,
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Asset.colorBlue,
                    width: 1,
                  ),
                ),
                prefixIcon: Icon(
                  Icons.man_outlined,
                  color: Asset.colorBlue,
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              validator: (value) => value == '' ? 'Tidak Boleh Kosong' : null,
              controller: _controllerNoOrtu,
              style: const TextStyle(
                color: Colors.black,
              ),
              decoration: InputDecoration(
                labelText: 'No Ortu',
                labelStyle: TextStyle(
                  color: Asset.colorBlue,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.white,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Asset.colorBlue,
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Asset.colorBlue,
                    width: 1,
                  ),
                ),
                prefixIcon: Icon(
                  Icons.phone,
                  color: Asset.colorBlue,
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
                    EventDB.updateBiodata(
                      '${_cUser.user.id_tabungan}',
                      'siswa',
                      _controllerNama.text,
                      _controllerJk.text,
                      _controllerTanggal.text,
                      _controllerTempat.text,
                      _controllerAlamat.text,
                      _controllerNohp.text,
                      _controllerKelas.text,
                      _controllerTanda.text,
                      _controllerNo.text,
                      _controllerEmail.text,
                      _controllerIbu.text,
                      _controllerAyah.text,
                      _controllerNoOrtu.text,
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
