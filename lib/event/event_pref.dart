import 'dart:convert';
import 'package:tabungan/model/user.dart';
import 'package:tabungan/model/tabungan.dart';
import 'package:tabungan/model/tabungan2.dart';
import 'package:tabungan/model/masuk.dart';
import 'package:tabungan/model/penarikan.dart';
import 'package:tabungan/model/transfer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EventPref {
  static void saveUser(User user) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('user', jsonEncode(user));
  }

  static Future<bool> isLogin() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('user') != null;
  }

  //Ambil Semua Data Siswa
  static Future<User?> getUser() async {
    User? user;
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? stringUser = pref.getString('user');
    if (stringUser != null) {
      Map<String, dynamic> mapUser = jsonDecode(stringUser);
      user = User.fromJson(mapUser);
    }
    return user;
  }

  //Ambil Semua Data Tabungan
  static Future<Tabungan?> getTabungan() async {
    Tabungan? tabungan;
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? stringTabungan = pref.getString('tabungan');
    if (stringTabungan != null) {
      Map<String, dynamic> mapTabungan = jsonDecode(stringTabungan);
      tabungan = Tabungan.fromJson(mapTabungan);
    }
    return tabungan;
  }

  //Ambil Semua Data Tabungan
  static Future<Tabungan2?> getTabungan2() async {
    Tabungan2? tabungan2;
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? stringTabungan2 = pref.getString('tabungan2');
    if (stringTabungan2 != null) {
      Map<String, dynamic> mapTabungan2 = jsonDecode(stringTabungan2);
      tabungan2 = Tabungan2.fromJson(mapTabungan2);
    }
    return tabungan2;
  }

  //Ambil Semua Data Setoran Today
  static Future<Masuk?> getSetoran() async {
    Masuk? masuk;
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? stringMasuk = pref.getString('masuk');
    if (stringMasuk != null) {
      Map<String, dynamic> mapMasuk = jsonDecode(stringMasuk);
      masuk = Masuk.fromJson(mapMasuk);
    }
    return masuk;
  }

  //Ambil Semua Data Penarikan
  static Future<Penarikan?> getPenarikan() async {
    Penarikan? penarikan;
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? stringPenarikan = pref.getString('penarikan');
    if (stringPenarikan != null) {
      Map<String, dynamic> mapPenarikan = jsonDecode(stringPenarikan);
      penarikan = Penarikan.fromJson(mapPenarikan);
    }
    return penarikan;
  }

  //Ambil Semua Data Penarikan
  static Future<Transfer?> getTransfer() async {
    Transfer? transfer;
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? stringTransfer = pref.getString('transfer');
    if (stringTransfer != null) {
      Map<String, dynamic> mapTransfer = jsonDecode(stringTransfer);
      transfer = Transfer.fromJson(mapTransfer);
    }
    return transfer;
  }

  static void clear() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.clear();
  }
}
