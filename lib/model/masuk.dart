// ignore_for_file: non_constant_identifier_names

class Masuk {
  String? id_masuk;
  String? id_tabungan;
  String? nama;
  DateTime tanggal;
  String? kelas;
  String? no_masuk;
  String? jumlah;
  String? keterangan;

  Masuk({
    this.id_masuk,
    this.id_tabungan,
    this.nama,
    required this.tanggal,
    this.kelas,
    this.no_masuk,
    this.jumlah,
    this.keterangan,
  });

  factory Masuk.fromJson(Map<String, dynamic> json) => Masuk(
        id_masuk: json['id_masuk'],
        id_tabungan: json['id_tabungan'],
        nama: json['nama'],
        kelas: json['kelas'],
        tanggal: DateTime.parse(json['tanggal']),
        jumlah: json['jumlah'],
        no_masuk: json['no_masuk'],
        keterangan: json['keterangan'],
      );

  Map<String, dynamic> toJson() => {
        'id_masuk': id_masuk,
        'id_tabungan': id_tabungan,
        'nama': nama,
        'kelas': kelas,
        'no_masuk': no_masuk,
        'jumlah': jumlah,
        'keterangan': keterangan,
      };
}
