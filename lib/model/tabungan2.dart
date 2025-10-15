// ignore_for_file: non_constant_identifier_names

class Tabungan2 {
  String? id_transaksi;
  String? id_tabungan;
  String? nama;
  String? kelas;
  String? tanggal;
  String? keterangan;
  String? no_masuk;
  String? no_keluar;
  String? kegiatan;
  String? nominal_m;
  String? nominal_k;

  Tabungan2({
    this.id_transaksi,
    this.id_tabungan,
    this.nama,
    this.kelas,
    required this.tanggal,
    this.keterangan,
    this.no_masuk,
    this.no_keluar,
    this.kegiatan,
    this.nominal_m,
    this.nominal_k,
  });

  factory Tabungan2.fromJson(Map<String, dynamic> json) => Tabungan2(
        id_transaksi: json['id_transaksi'],
        id_tabungan: json['id_tabungan'],
        nama: json['nama'],
        kelas: json['kelas'],
        tanggal: json['tanggal'],
        keterangan: json['keterangan'],
        no_masuk: json['no_masuk'],
        no_keluar: json['no_keluar'],
        kegiatan: json['kegiatan'],
        nominal_m: json['nominal_m'],
        nominal_k: json['nominal_k'],
      );

  Map<String, dynamic> toJson() => {
        'id_transaksi': id_transaksi,
        'id_tabungan': id_tabungan,
        'nama': nama,
        'kelas': kelas,
        'tanggal': tanggal,
        'keterangan': keterangan,
        'no_masuk': no_masuk,
        'no_keluar': no_keluar,
        'kegiatan': kegiatan,
        'nominal_m': nominal_m,
        'nominal_k': nominal_k,
      };
}
