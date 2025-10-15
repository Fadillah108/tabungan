// ignore_for_file: non_constant_identifier_names

class User {
  String? id;
  String? id_tabungan;
  String? nama;
  String? jk;
  String? tanggal_lahir;
  String? tempat_lahir;
  String? saldo;
  String? alamat;
  String? no_wa;
  String? kelas;
  String? tanda_pengenal;
  String? no_pengenal;
  String? transaksi_terakhir;
  String? email;
  String? nama_ibu;
  String? nama_ayah;
  String? no_ortu;
  String? username;
  String? password1;
  String? password2;
  String? role;
  String? foto;

  User({
    this.id,
    this.id_tabungan,
    this.nama,
    this.jk,
    this.tanggal_lahir,
    this.tempat_lahir,
    this.saldo,
    this.alamat,
    this.no_wa,
    this.kelas,
    this.tanda_pengenal,
    this.no_pengenal,
    this.transaksi_terakhir,
    this.email,
    this.nama_ibu,
    this.nama_ayah,
    this.no_ortu,
    this.username,
    this.password1,
    this.password2,
    this.role,
    this.foto,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id'],
        id_tabungan: json['id_tabungan'],
        nama: json['nama'],
        jk: json['jk'],
        tanggal_lahir: json['tanggal_lahir'],
        tempat_lahir: json['tempat_lahir'],
        saldo: json['saldo'],
        alamat: json['alamat'],
        no_wa: json['no_wa'],
        kelas: json['kelas'],
        tanda_pengenal: json['tanda_pengenal'],
        no_pengenal: json['no_pengenal'],
        transaksi_terakhir: json['transaksi_terakhir'],
        email: json['email'],
        nama_ibu: json['nama_ibu'],
        nama_ayah: json['nama_ayah'],
        no_ortu: json['no_ortu'],
        username: json['username'],
        password1: json['password1'],
        password2: json['password2'],
        role: json['role'],
        foto: json['foto'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'id_tabungan': id_tabungan,
        'nama': nama,
        'jk': jk,
        'tanggal_lahir': tanggal_lahir,
        'tempat_lahir': tempat_lahir,
        'saldo': saldo,
        'alamat': alamat,
        'no_wa': no_wa,
        'kelas': kelas,
        'tanda_pengenal': tanda_pengenal,
        'no_pengenal': no_pengenal,
        'transaksi_terakhir': transaksi_terakhir,
        'email': email,
        'nama_ibu': nama_ibu,
        'nama_ayah': nama_ayah,
        'no_ortu': no_ortu,
        'username': username,
        'password1': password1,
        'password2': password2,
        'role': role,
        'foto': foto,
      };
}
