// ignore_for_file: library_private_types_in_public_api

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/event/event_pref.dart';
import 'package:tabungan/controller/c_user.dart';
import 'package:tabungan/login2.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:fdottedline_nullsafety/fdottedline__nullsafety.dart';

class UpdateFoto extends StatefulWidget {
  const UpdateFoto({super.key});

  @override
  _CreateState createState() => _CreateState();
}

class _CreateState extends State<UpdateFoto> {
  final formKey = GlobalKey<FormState>();
  final _controllerFoto = TextEditingController();
  final _controllerIdsiswa = TextEditingController();

  final CUser _cUser = Get.put(CUser());

  @override
  void initState() {
    if (_cUser.user.id_tabungan != null) {
      _controllerFoto.text = '${_cUser.user.foto}';
      _controllerIdsiswa.text = '${_cUser.user.id_tabungan}';
    }
    super.initState();
  }

  // ignore: strict_top_level_inference
  void _onConfirm(context) async {
    var res = await uploadImage(_imageFile!.path, uploadUrl);
    // ignore: avoid_print
    print(res);
    EventPref.clear();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Login2()),
    );
    alertberhasil();
  }

  void alertfotokosong() {
    Fluttertoast.showToast(
      msg: "Kamu belum memilih foto",
      gravity: ToastGravity.CENTER,
      toastLength: Toast.LENGTH_SHORT,
      timeInSecForIosWeb: 5,
      backgroundColor: Colors.black87,
      textColor: Colors.white,
    );
  }

  void alertberhasil() {
    Fluttertoast.showToast(
      msg: "Foto Berhasil diubah. Silahkan Login Kembali",
      toastLength: Toast.LENGTH_SHORT,
      timeInSecForIosWeb: 5,
      backgroundColor: Colors.black87,
      textColor: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        titleSpacing: 0,
        title: const Text('Ubah Foto'),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[Asset.colorGreen, Asset.colorBlue],
            ),
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // const Text('Foto Profil',
              //     textAlign: TextAlign.left,
              //     style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              const SizedBox(height: 20),
              Center(
                child: FutureBuilder<void>(
                  future: retriveLostData(),
                  builder:
                      (BuildContext context, AsyncSnapshot<void> snapshot) {
                    return _previewImage();
                  },
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Tap Foto diatas untuk Memilih Foto",
                style: TextStyle(color: Colors.red, fontSize: 12),
              ),
              const SizedBox(height: 30),
              Container(
                width: 200,
                height: 45,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Asset.colorGreen, Asset.colorBlue],
                    begin: FractionalOffset.topLeft,
                    end: FractionalOffset.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: TextButton(
                  child: const Padding(
                    padding: EdgeInsets.all(0),
                    child: Text(
                      "UPLOAD FOTO",
                      style: TextStyle(color: Colors.white, fontSize: 17),
                    ),
                  ),
                  onPressed: () {
                    if (_imageFile != null) {
                      _onConfirm(context);
                    } else {
                      alertfotokosong();
                    }
                  },
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  XFile? _imageFile;
  final String uploadUrl =
      'https://tabungan.boash.sch.id/flutter_api/update_foto.php';
  final ImagePicker _picker = ImagePicker();

  // ignore: strict_top_level_inference
  Future<String?> uploadImage(filepath, url) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    request.files.add(await http.MultipartFile.fromPath('image', filepath));
    request.fields['username'] = '${_cUser.user.id_tabungan}';
    var res = await request.send();

    return res.reasonPhrase;
  }

  Future<void> retriveLostData() async {
    // ignore: deprecated_member_use
    final LostDataResponse response = await _picker.retrieveLostData();
    if (response.isEmpty) {
      return;
    }
    if (response.file != null) {
      setState(() {
        // _imageFile = response.file! as XFile?;
        _imageFile = response.file!;
      });
    } else {
      // ignore: avoid_print
      //print('Retrieve error ' + response.exception!.code);
      if (kDebugMode) {
        print('Retrieve error ${response.exception!.code}');
      }
    }
  }

  Widget _previewImage() {
    if (_imageFile != null) {
      return GestureDetector(
        child: FDottedLine(
          color: Colors.blueAccent,
          strokeWidth: 2.0,
          dottedLength: 8.0,
          space: 5.0,
          corner: FDottedLineCorner.all(100.0),
          child: Container(
            color: Colors.blueAccent,
            alignment: Alignment.center,
            width: 200,
            height: 200,
            // decoration: BoxDecoration(
            //   border: Border.all(
            //     color: Colors.blue,
            //   ),
            //   borderRadius: BorderRadius.circular(10.0),
            // ),
            child: Image.file(File(_imageFile!.path), fit: BoxFit.cover),
          ),
        ),
        onTap: () {
          _pickImage();
        },
      );
    } else {
      return GestureDetector(
        child: FDottedLine(
          color: Asset.colorBlue,
          strokeWidth: 5.0,
          dottedLength: 15.0,
          space: 0.0,
          corner: FDottedLineCorner.all(100.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.blueGrey.withAlpha(20),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(
                  "https://tabungan.boash.sch.id/assets/images/${_cUser.user.foto}",
                ),
              ),
            ),
            height: 150,
            width: 150,
          ),
        ),
        onTap: () {
          _pickImage();
        },
      );
    }
  }

  void _pickImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
      );
      setState(() {
        _imageFile = pickedFile as XFile;
      });
    } catch (e) {
      // ignore: avoid_print
      print("Image picker error $e");
    }
  }
}
