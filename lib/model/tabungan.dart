// ignore_for_file: non_constant_identifier_names

class Tabungan {
  String? id_transaksi;
  String? id_tabungan;
  String? nama;
  String? kelas;
  DateTime tanggal;
  String keterangan;
  String? no_masuk;
  String? no_keluar;
  String kegiatan;
  String? nominal_m;
  String? nominal_k;
  String? namauser;

  Tabungan({
    this.id_transaksi,
    this.id_tabungan,
    this.nama,
    this.kelas,
    required this.tanggal,
    required this.keterangan,
    this.no_masuk,
    this.no_keluar,
    required this.kegiatan,
    this.nominal_m,
    this.nominal_k,
    this.namauser,
  });

  factory Tabungan.fromJson(Map<String, dynamic> json) => Tabungan(
        id_transaksi: json['id_transaksi'],
        id_tabungan: json['id_tabungan'],
        nama: json['nama'],
        kelas: json['kelas'],
        keterangan: json['keterangan'],
        tanggal: DateTime.parse(json['tanggal']),
        no_masuk: json['no_masuk'],
        no_keluar: json['no_keluar'],
        kegiatan: json['kegiatan'],
        nominal_m: json['nominal_m'],
        nominal_k: json['nominal_k'],
        namauser: json['namauser'],
      );

  Map<String, dynamic> toJson() => {
        'id_transaksi': id_transaksi,
        'id_tabungan': id_tabungan,
        'nama': nama,
        'kelas': kelas,
        'keterangan': keterangan,
        'no_masuk': no_masuk,
        'no_keluar': no_keluar,
        'kegiatan': kegiatan,
        'nominal_m': nominal_m,
        'nominal_k': nominal_k,
        'namauser': namauser,
      };
}
