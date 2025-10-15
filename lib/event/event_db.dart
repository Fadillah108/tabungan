// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'package:tabungan/model/transfer.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:tabungan/config/api.dart';
import 'package:tabungan/event/event_pref.dart';
import 'package:tabungan/model/user.dart';
import 'package:tabungan/model/tabungan.dart';
import 'package:tabungan/model/tabungan2.dart';
import 'package:tabungan/model/masuk.dart';
import 'package:tabungan/model/penarikan.dart';
import 'package:http/http.dart' as http;
import 'package:tabungan/home.dart';
import 'package:tabungan/login2.dart';
import 'package:tabungan/page/detail_transfer.dart';
import 'package:tabungan/widget/info.dart';

class EventDB {
  // Login
  static Future<User?> login(String nohp, String pass) async {
    User? user;
    try {
      var response = await http.post(Uri.parse(Api.login), body: {
        'nohp': nohp,
        'pass': pass,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          user = User.fromJson(responseBody['user']);
          EventPref.saveUser(user);
          Info.snackbar('Login Berhasil');
          Future.delayed(const Duration(milliseconds: 500), () {
            Get.off(
              user!.role == 'siswa'
                  ? const Beranda()
                  : user.role == 'Siswa'
                      ? const Beranda()
                      : const Beranda(),
            );
          });
        } else {
          Info.snackbar('Login Gagal! Username atau Password Salah');
        }
      } else {
        Info.snackbar('Server Penuh');
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return user;
  }

  //Biodata Siswa Berdasarkan ID
  static Future<List<User>> getID(String id_tabungan) async {
    List<User> listID = [];
    try {
      var response = await http.post(Uri.parse(Api.getUsers), body: {
        'id_tabungan': id_tabungan,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          var users = responseBody['user'];
          users.forEach((user) {
            listID.add(User.fromJson(user));
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return listID;
  }

  //Tambah Siswa
  static Future<String> addSiswa(String id_tabungan, String nama, String no_wa,
      String role, String username, String password2) async {
    String reason;
    try {
      var response = await http.post(Uri.parse(Api.addUser), body: {
        'id_tabungan': id_tabungan,
        'nama': nama,
        'no_wa': no_wa,
        'role': role,
        'username': username,
        'password2': password2,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          reason = 'Berhasil Tambah $role';
        } else {
          reason = responseBody['reason'];
        }
      } else {
        reason = 'Request Gagal';
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      reason = e.toString();
    }
    return reason;
  }

  //Update Akun Berdasarkan ID
  static Future<void> updateUser(String id_tabungan, String username,
      String password2, String role) async {
    try {
      var response = await http.post(Uri.parse(Api.updateUser), body: {
        'id_tabungan': id_tabungan,
        'username': username,
        'password2': password2,
        'role': role,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          Info.snackbar('Berhasil Update Akun');
          EventPref.clear();
          Get.offAll(const Login2());
        } else {
          Info.snackbar('Gagal Update Akun');
        }
      } else {
        Info.snackbar('Request Gagal');
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  //Update Biodata Berdasarkan ID
  static Future<void> updateBiodata(
      String id_tabungan,
      String role,
      String nama,
      String jk,
      String tanggal_lahir,
      String tempat_lahir,
      String alamat,
      String no_wa,
      String kelas,
      String tanda_pengenal,
      String no_pengenal,
      String email,
      String nama_ibu,
      String nama_ayah,
      String no_ortu) async {
    try {
      var response = await http.post(Uri.parse(Api.updateBiodata), body: {
        'id_tabungan': id_tabungan,
        'role': role,
        'nama': nama,
        'jk': jk,
        'tanggal_lahir': tanggal_lahir,
        'tempat_lahir': tempat_lahir,
        'alamat': alamat,
        'no_wa': no_wa,
        'kelas': kelas,
        'tanda_pengenal': tanda_pengenal,
        'no_pengenal': no_pengenal,
        'email': email,
        'nama_ibu': nama_ibu,
        'nama_ayah': nama_ayah,
        'no_ortu': no_ortu,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          Info.snackbar('Berhasil Update Biodata');
          EventPref.clear();
          Get.offAll(const Login2());
        } else {
          Info.snackbar('Gagal Update Biodata');
        }
      } else {
        Info.snackbar('Request Gagal');
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  // Daftar Siswa
  static Future<List<User>> getUser(String role) async {
    List<User> listUser = [];
    try {
      var response = await http.post(Uri.parse(Api.getUsers), body: {
        'role': role,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          var users = responseBody['user'];
          users.forEach((user) {
            listUser.add(User.fromJson(user));
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return listUser;
  }

  //Daftar Tabungan Berdasarkan ID
  static Future<List<Tabungan>> getTabungan(String id_tabungan) async {
    List<Tabungan> listTabungan = [];
    try {
      var response = await http.post(Uri.parse(Api.getsTabungan), body: {
        'id_tabungan': id_tabungan,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          var tabunganku = responseBody['tabungan'];
          tabunganku.forEach((tabungan) {
            listTabungan.add(Tabungan.fromJson(tabungan));
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return listTabungan;
  }

  //Daftar Tabungan Berdasarkan ID
  static Future<List<Tabungan2>> getTabungan2(String id_tabungan) async {
    List<Tabungan2> listTabungan2 = [];
    try {
      var response = await http.post(Uri.parse(Api.getsTabungan2), body: {
        'id_tabungan': id_tabungan,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          var tabunganku2 = responseBody['tabungan2'];
          tabunganku2.forEach((tabungan2) {
            listTabungan2.add(Tabungan2.fromJson(tabungan2));
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return listTabungan2;
  }

  //Daftar Tabungan Harian Berdasarkan ID
  static Future<List<Tabungan>> getTabungantoday(String id_tabungan) async {
    List<Tabungan> listTabungantoday = [];
    try {
      var response = await http.post(Uri.parse(Api.getsTabungantoday), body: {
        'id_tabungan': id_tabungan,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          var tabungan = responseBody['tabungan'];
          tabungan.forEach((tabungan) {
            listTabungantoday.add(Tabungan.fromJson(tabungan));
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return listTabungantoday;
  }

  //Daftar Tabungan Limit 5 Berdasarkan ID
  static Future<List<Tabungan>> getTabungan5(String id_tabungan) async {
    List<Tabungan> listTabungan5 = [];
    try {
      var response = await http.post(Uri.parse(Api.getsTabungan5), body: {
        'id_tabungan': id_tabungan,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          var tabungan = responseBody['tabungan'];
          tabungan.forEach((tabungan) {
            listTabungan5.add(Tabungan.fromJson(tabungan));
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return listTabungan5;
  }

  //Daftar Tabungan Jumlah Harian Berdasarkan ID
  static Future<List<Tabungan2>> getjumTabungantoday(String id_tabungan) async {
    List<Tabungan2> listjumTabungan = [];
    try {
      var response =
          await http.post(Uri.parse(Api.getsJumlahtabungantoday), body: {
        'id_tabungan': id_tabungan,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          var tabungan = responseBody['tabungan'];
          tabungan.forEach((tabungan) {
            listjumTabungan.add(Tabungan2.fromJson(tabungan));
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return listjumTabungan;
  }

  //Daftar Tabungan Jumlah Minggu Berdasarkan ID
  static Future<List<Tabungan2>> getjumTabunganminggu(
      String id_tabungan) async {
    List<Tabungan2> listjumTabunganweek = [];
    try {
      var response =
          await http.post(Uri.parse(Api.getsJumlahtabunganminggu), body: {
        'id_tabungan': id_tabungan,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          var tabungan = responseBody['tabungan'];
          tabungan.forEach((tabungan) {
            listjumTabunganweek.add(Tabungan2.fromJson(tabungan));
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return listjumTabunganweek;
  }

  //Daftar Tabungan Jumlah Bulan Berdasarkan ID
  static Future<List<Tabungan2>> getjumTabunganbulan(String id_tabungan) async {
    List<Tabungan2> listjumTabunganmon = [];
    try {
      var response =
          await http.post(Uri.parse(Api.getsJumlahtabunganbulan), body: {
        'id_tabungan': id_tabungan,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          var tabungan = responseBody['tabungan'];
          tabungan.forEach((tabungan) {
            listjumTabunganmon.add(Tabungan2.fromJson(tabungan));
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return listjumTabunganmon;
  }

  //Daftar Tabungan Jumlah Bulan Berdasarkan ID
  static Future<List<Tabungan2>> getjumTabunganall(String id_tabungan) async {
    List<Tabungan2> listjumTabunganall = [];
    try {
      var response =
          await http.post(Uri.parse(Api.getsJumlahtabunganall), body: {
        'id_tabungan': id_tabungan,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          var tabungan = responseBody['tabungan'];
          tabungan.forEach((tabungan) {
            listjumTabunganall.add(Tabungan2.fromJson(tabungan));
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return listjumTabunganall;
  }

  //Daftar Masuk Berdasarkan ID
  static Future<List<Masuk>> getSetoran(String id_tabungan) async {
    List<Masuk> listMasuk = [];
    try {
      var response = await http.post(Uri.parse(Api.getsMasuk), body: {
        'id_tabungan': id_tabungan,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          var masukku = responseBody['setoran'];
          masukku.forEach((masuk) {
            listMasuk.add(Masuk.fromJson(masuk));
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return listMasuk;
  }

  //Daftar Penarikan Berdasarkan ID
  static Future<List<Penarikan>> getPenarikan(String id_tabungan) async {
    List<Penarikan> listPenarikan = [];
    try {
      var response = await http.post(Uri.parse(Api.getsPenarikan), body: {
        'id_tabungan': id_tabungan,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          var penarikanku = responseBody['penarikan'];
          penarikanku.forEach((penarikan) {
            listPenarikan.add(Penarikan.fromJson(penarikan));
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return listPenarikan;
  }

  //Daftar Transfer Berdasarkan ID
  static Future<List<Transfer>> getTransfer(String id_tabungan) async {
    List<Transfer> listTransfer = [];
    try {
      var response = await http.post(Uri.parse(Api.getsTransfer), body: {
        'id_tabungan': id_tabungan,
      });
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        if (responseBody['success']) {
          var transferku = responseBody['transfer'];
          transferku.forEach((transfer) {
            listTransfer.add(Transfer.fromJson(transfer));
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return listTransfer;
  }

  //Tambah Transfer
  // static Future<String> addTransfer(String id_tabungan, String id_target,
  //     String password, String ket, String nominal) async {
  //   String reason;
  //   try {
  //     var response = await http.post(Uri.parse(Api.addsTransfer), body: {
  //       'id_tabungan': id_tabungan,
  //       'id_target': id_target,
  //       'password': password,
  //       'ket': ket,
  //       'nominal': nominal,
  //     });
  //     if (response.statusCode == 200) {
  //       var responseBody = jsonDecode(response.body);
  //       if (responseBody['success']) {
  //         reason = 'Transfer Berhasil';
  //         Get.to(const DaftarTransfer());
  //       } else {
  //         reason = responseBody['reason'];
  //       }
  //     } else {
  //       reason = 'Transfer Gagal';
  //     }
  //   } catch (e) {
  //     if (kDebugMode) {
  //       print(e);
  //     }
  //     reason = e.toString();
  //   }
  //   return reason;
  // }

  static Future<String> addTransfer(
    String id_tabungan,
    String id_target,
    String password,
    String ket,
    String nominal,
  ) async {
    String reason = 'Transfer Gagal';

    try {
      var response = await http.post(Uri.parse(Api.addsTransfer), body: {
        'id_tabungan': id_tabungan,
        'id_target': id_target,
        'password': password,
        'ket': ket,
        'nominal': nominal,
      });

      if (kDebugMode) {
        print('Status Code: ${response.statusCode}');
        print('Response Body: ${response.body}');
      }

      if (response.statusCode == 200) {
        try {
          var responseBody = jsonDecode(response.body);

          if (responseBody['success'] == true && responseBody['data'] != null) {
            final transfer = Transfer.fromJson(responseBody['data']);
            Get.to(() => DetailTransfer(transfer: transfer));
            reason = 'Transfer Berhasil';
          } else if (responseBody.containsKey('reason')) {
            reason = responseBody['reason'];
          }
        } catch (e) {
          reason = 'Gagal membaca respon dari server.';
          if (kDebugMode) {
            print('JSON parsing error: $e');
          }
        }
      } else {
        reason = 'Koneksi ke server gagal (${response.statusCode})';
      }
    } catch (e) {
      if (kDebugMode) {
        print('Exception: $e');
      }
      reason = 'Terjadi kesalahan: ${e.toString()}';
    }

    return reason;
  }
}
