// ignore_for_file: non_constant_identifier_names

class Penarikan {
  String? id_keluar;
  String? id_tabungan;
  String? nama;
  DateTime tanggal;
  String? kelas;
  String? no_keluar;
  String? jumlah;
  String? keterangan;

  Penarikan({
    this.id_keluar,
    this.id_tabungan,
    this.nama,
    required this.tanggal,
    this.kelas,
    this.no_keluar,
    this.jumlah,
    this.keterangan,
  });

  factory Penarikan.fromJson(Map<String, dynamic> json) => Penarikan(
        id_keluar: json['id_keluar'],
        id_tabungan: json['id_tabungan'],
        nama: json['nama'],
        kelas: json['kelas'],
        tanggal: DateTime.parse(json['tanggal']),
        jumlah: json['jumlah'],
        no_keluar: json['no_keluar'],
        keterangan: json['keterangan'],
      );

  Map<String, dynamic> toJson() => {
        'id_keluar': id_keluar,
        'id_tabungan': id_tabungan,
        'nama': nama,
        'kelas': kelas,
        'no_keluar': no_keluar,
        'jumlah': jumlah,
        'keterangan': keterangan,
      };
}
