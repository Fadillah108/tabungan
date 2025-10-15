// ignore_for_file: library_private_types_in_public_api

import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/model/tabungan.dart';
import 'package:intl/intl.dart';
import 'package:tabungan/controller/fungsi.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:from_css_color/from_css_color.dart';

class DetailTabungan extends StatefulWidget {
  @override
  _DetailTabunganState createState() => _DetailTabunganState();
  final Tabungan tabungan;
  const DetailTabungan({required this.tabungan, super.key});
}

class _DetailTabunganState extends State<DetailTabungan> {
  final _controller = ScreenshotController();
  int decimalDigit = 0;
  final _screenshotController = ScreenshotController();
  late FToast fToast;

  @override
  void initState() {
    super.initState();
    fToast = FToast();
    fToast.init(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Screenshot(
        controller: _controller,
        child: Column(
          children: <Widget>[
            Screenshot(
              controller: _screenshotController,
              child: Stack(
                children: <Widget>[
                  Container(
                    color: fromCssColor('#f2f6fa'),
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 0.0),
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      height: 300.0,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/background.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 50.0),
                    child: Center(
                      child: Text(
                        'Detail ${widget.tabungan.kegiatan}',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.getFont(
                          'Kanit',
                          fontSize: 20,
                          color: const Color.fromARGB(255, 255, 255, 255),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 100.0,
                    left: 55.0,
                    child: Center(
                      child: Row(
                        children: <Widget>[
                          Container(
                            width: 8.0,
                            height: 8.0,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40.0),
                              color: Colors.white,
                            ),
                          ),
                          Container(
                            width: 120.0,
                            height: 1.0,
                            color: Colors.white,
                          ),
                          const Icon(
                            Icons.attach_money_outlined,
                            color: Colors.white,
                            size: 30.0,
                          ),
                          Container(
                            width: 120.0,
                            height: 1.0,
                            color: Colors.white,
                          ),
                          Container(
                            width: 8.0,
                            height: 8.0,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40.0),
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 150.0,
                    left: 30.0,
                    right: 30.0,
                    child: ClipPath(
                      clipper: MyClipper(),
                      child: Container(
                        width: 200.0,
                        height: 510.0,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              if (widget.tabungan.kegiatan == 'Tabungan Masuk')
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: <Widget>[
                                    Container(
                                      width: 120.0,
                                      height: 25.0,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          30.0,
                                        ),
                                        border: Border.all(
                                          width: 1.0,
                                          color: Colors.green,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          '#${widget.tabungan.no_masuk}',
                                          style: const TextStyle(
                                            color: Colors.green,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: <Widget>[
                                        Container(
                                          width: 100.0,
                                          height: 20.0,
                                          decoration: const BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                'assets/text.png',
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              if (widget.tabungan.kegiatan == 'Tabungan Keluar')
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: <Widget>[
                                    Container(
                                      width: 120.0,
                                      height: 25.0,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          30.0,
                                        ),
                                        border: Border.all(
                                          width: 1.0,
                                          color: Colors.green,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          '#${widget.tabungan.no_keluar}',
                                          style: const TextStyle(
                                            color: Colors.green,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: <Widget>[
                                        Container(
                                          width: 100.0,
                                          height: 20.0,
                                          decoration: const BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                'assets/text.png',
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              if (widget.tabungan.kegiatan == 'Transfer Masuk')
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: <Widget>[
                                    Container(
                                      width: 120.0,
                                      height: 25.0,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          30.0,
                                        ),
                                        border: Border.all(
                                          width: 1.0,
                                          color: Colors.green,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          '#${widget.tabungan.no_masuk}',
                                          style: const TextStyle(
                                            color: Colors.green,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: <Widget>[
                                        Container(
                                          width: 100.0,
                                          height: 20.0,
                                          decoration: const BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                'assets/text.png',
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              if (widget.tabungan.kegiatan == 'Transfer Keluar')
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: <Widget>[
                                    Container(
                                      width: 120.0,
                                      height: 25.0,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          30.0,
                                        ),
                                        border: Border.all(
                                          width: 1.0,
                                          color: Colors.green,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          '#${widget.tabungan.no_keluar}',
                                          style: const TextStyle(
                                            color: Colors.green,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: <Widget>[
                                        Container(
                                          width: 100.0,
                                          height: 20.0,
                                          decoration: const BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                'assets/text.png',
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              if (widget.tabungan.kegiatan == 'Tabungan Masuk')
                                const Padding(
                                  padding: EdgeInsets.only(top: 20.0, left: 10),
                                  child: Text(
                                    'Invoice Tabungan Masuk',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                              if (widget.tabungan.kegiatan == 'Tabungan Keluar')
                                const Padding(
                                  padding: EdgeInsets.only(top: 20.0, left: 10),
                                  child: Text(
                                    'Invoice Penarikan',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                              if (widget.tabungan.kegiatan == 'Transfer Masuk')
                                const Padding(
                                  padding: EdgeInsets.only(top: 20.0, left: 10),
                                  child: Text(
                                    'Invoice Transfer Masuk',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                              if (widget.tabungan.kegiatan == 'Transfer Keluar')
                                const Padding(
                                  padding: EdgeInsets.only(top: 20.0, left: 10),
                                  child: Text(
                                    'Invoice Transfer Keluar',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                              Padding(
                                padding: const EdgeInsets.only(top: 25.0),
                                child: Column(
                                  children: <Widget>[
                                    if (widget.tabungan.kegiatan ==
                                        'Tabungan Masuk')
                                      ticketDetailsWidget(
                                        'Nama',
                                        '${widget.tabungan.nama}',
                                        'Tanggal',
                                        DateFormat(
                                          "d MMMM yyyy",
                                          "id_ID",
                                        ).format(widget.tabungan.tanggal),
                                      ),
                                    if (widget.tabungan.kegiatan ==
                                        'Tabungan Keluar')
                                      ticketDetailsWidget(
                                        'Nama',
                                        '${widget.tabungan.nama}',
                                        'Tanggal',
                                        DateFormat(
                                          "d MMMM yyyy",
                                          "id_ID",
                                        ).format(widget.tabungan.tanggal),
                                      ),
                                    if (widget.tabungan.kegiatan ==
                                        'Transfer Masuk')
                                      ticketDetailsWidget(
                                        'Pengirim',
                                        '${widget.tabungan.namauser}',
                                        'Tanggal',
                                        DateFormat(
                                          "d MMMM yyyy",
                                          "id_ID",
                                        ).format(widget.tabungan.tanggal),
                                      ),
                                    if (widget.tabungan.kegiatan ==
                                        'Transfer Keluar')
                                      ticketDetailsWidget(
                                        'Pengirim',
                                        '${widget.tabungan.nama}',
                                        'Tanggal',
                                        DateFormat(
                                          "d MMMM yyyy",
                                          "id_ID",
                                        ).format(widget.tabungan.tanggal),
                                      ),
                                    if (widget.tabungan.kegiatan ==
                                        'Tabungan Masuk')
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 12.0,
                                          right: 40.0,
                                        ),
                                        child: ticketDetailsWidget(
                                          'Kelas',
                                          '${widget.tabungan.kelas}',
                                          ' ',
                                          ' ',
                                        ),
                                      ),
                                    if (widget.tabungan.kegiatan ==
                                        'Tabungan Keluar')
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 12.0,
                                          right: 40.0,
                                        ),
                                        child: ticketDetailsWidget(
                                          'Kelas',
                                          '${widget.tabungan.kelas}',
                                          ' ',
                                          ' ',
                                        ),
                                      ),
                                    if (widget.tabungan.kegiatan ==
                                        'Transfer Keluar')
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 12.0,
                                          right: 40.0,
                                        ),
                                        child: ticketDetailsWidget(
                                          'Penerima',
                                          '${widget.tabungan.namauser}',
                                          ' ',
                                          ' ',
                                        ),
                                      ),
                                    if (widget.tabungan.kegiatan ==
                                        'Tabungan Masuk')
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 12.0,
                                          right: 40.0,
                                        ),
                                        child: ticketDetailsWidget(
                                          'Nominal',
                                          CurrencyFormat.convertToIdr(
                                            widget.tabungan.nominal_m,
                                            decimalDigit,
                                          ),
                                          ' ',
                                          ' ',
                                        ),
                                      ),
                                    if (widget.tabungan.kegiatan ==
                                        'Tabungan Keluar')
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 12.0,
                                          right: 40.0,
                                        ),
                                        child: ticketDetailsWidget(
                                          'Nominal',
                                          CurrencyFormat.convertToIdr(
                                            widget.tabungan.nominal_k,
                                            decimalDigit,
                                          ),
                                          ' ',
                                          ' ',
                                        ),
                                      ),
                                    if (widget.tabungan.kegiatan ==
                                        'Transfer Masuk')
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 12.0,
                                          right: 40.0,
                                        ),
                                        child: ticketDetailsWidget(
                                          'Nominal',
                                          CurrencyFormat.convertToIdr(
                                            widget.tabungan.nominal_m,
                                            decimalDigit,
                                          ),
                                          ' ',
                                          ' ',
                                        ),
                                      ),
                                    if (widget.tabungan.kegiatan ==
                                        'Transfer Keluar')
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 12.0,
                                          right: 40.0,
                                        ),
                                        child: ticketDetailsWidget(
                                          'Nominal',
                                          CurrencyFormat.convertToIdr(
                                            widget.tabungan.nominal_k,
                                            decimalDigit,
                                          ),
                                          ' ',
                                          ' ',
                                        ),
                                      ),
                                    if (widget.tabungan.kegiatan ==
                                        'Tabungan Keluar')
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 12.0,
                                          right: 40.0,
                                        ),
                                        child: ticketDetailsWidget(
                                          'Keterangan',
                                          widget.tabungan.keterangan,
                                          ' ',
                                          ' ',
                                        ),
                                      ),
                                    if (widget.tabungan.kegiatan !=
                                        'Tabungan Keluar')
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 12.0,
                                          right: 40.0,
                                        ),
                                        child: ticketDetailsWidget(
                                          'Keterangan',
                                          '-',
                                          ' ',
                                          ' ',
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 15.0),
                                child: Container(
                                  width: 300.0,
                                  height: 1.0,
                                  color: Colors.grey,
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.only(top: 10.0),
                              ),
                              if (widget.tabungan.kegiatan == 'Tabungan Masuk')
                                Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Center(
                                    child: QrImageView(
                                      version: 2,
                                      backgroundColor: Colors.white,
                                      // ignore: deprecated_member_use
                                      foregroundColor: Colors.black,
                                      errorCorrectionLevel:
                                          QrErrorCorrectLevel.M,
                                      size: 110,
                                      data: widget.tabungan.no_masuk ?? '',
                                    ),
                                  ),
                                ),
                              if (widget.tabungan.kegiatan == 'Tabungan Keluar')
                                Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Center(
                                    child: QrImageView(
                                      version: 2,
                                      backgroundColor: Colors.white,
                                      // ignore: deprecated_member_use
                                      foregroundColor: Colors.black,
                                      errorCorrectionLevel:
                                          QrErrorCorrectLevel.M,
                                      size: 110,
                                      data: widget.tabungan.no_keluar ?? '',
                                    ),
                                  ),
                                ),
                              if (widget.tabungan.kegiatan == 'Transfer Masuk')
                                Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Center(
                                    child: QrImageView(
                                      version: 2,
                                      backgroundColor: Colors.white,
                                      // ignore: deprecated_member_use
                                      foregroundColor: Colors.black,
                                      errorCorrectionLevel:
                                          QrErrorCorrectLevel.M,
                                      size: 110,
                                      data: widget.tabungan.no_masuk ?? '',
                                    ),
                                  ),
                                ),
                              if (widget.tabungan.kegiatan == 'Transfer Keluar')
                                Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Center(
                                    child: QrImageView(
                                      version: 2,
                                      backgroundColor: Colors.white,
                                      // ignore: deprecated_member_use
                                      foregroundColor: Colors.black,
                                      errorCorrectionLevel:
                                          QrErrorCorrectLevel.M,
                                      size: 110,
                                      data: widget.tabungan.no_keluar ?? '',
                                    ),
                                  ),
                                ),
                              const Padding(
                                padding: EdgeInsets.all(0),
                                child: Center(
                                  child: Text(
                                    'Terima Kasih Sudah Melakukan Transaksi',
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 5 * 5),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 680.0),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 10 * 4,
                            width: 10 * 15,
                            // decoration: BoxDecoration(
                            //     gradient: LinearGradient(
                            //       colors: [Asset.colorGreen, Asset.colorGreen],
                            //       begin: FractionalOffset.topLeft,
                            //       end: FractionalOffset.bottomRight,
                            //     ),
                            //     borderRadius: BorderRadius.circular(25)),
                            child: Center(
                              child: TextButton(
                                style: TextButton.styleFrom(
                                  backgroundColor: Asset.colorGreen,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                ),
                                onPressed: _takeScreenshot,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    // TextButton(
                                    //   child: Text('Take Screenshot and Share'),
                                    //   onPressed: _takeScreenshot,
                                    // )
                                    const Icon(
                                      Icons.share,
                                      size: 20,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(width: 2 * 5),
                                    Text(
                                      "Bagikan",
                                      style: GoogleFonts.getFont(
                                        'Secular One',
                                        fontSize: 13,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 5 * 5),
                          SizedBox(
                            height: 10 * 4,
                            width: 10 * 15,
                            // decoration: BoxDecoration(
                            //     gradient: LinearGradient(
                            //       colors: [Asset.colorBlue, Asset.colorBlue],
                            //       begin: FractionalOffset.topLeft,
                            //       end: FractionalOffset.bottomRight,
                            //     ),
                            //     borderRadius: BorderRadius.circular(25)),
                            child: Center(
                              child: TextButton(
                                style: TextButton.styleFrom(
                                  backgroundColor: Asset.colorBlue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                ),
                                onPressed: _SaveScreenshot,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    const Icon(
                                      Icons.download,
                                      size: 20,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(width: 2 * 5),
                                    Text(
                                      "Simpan",
                                      style: GoogleFonts.getFont(
                                        'Secular One',
                                        fontSize: 13,
                                        color: Colors.white,
                                      ),
                                    ), // text
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget ticketDetailsWidget(
    String firstTitle,
    String firstDesc,
    String secondTitle,
    String secondDesc,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(firstTitle, style: const TextStyle(color: Colors.grey)),
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  firstDesc,
                  style: const TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(secondTitle, style: const TextStyle(color: Colors.grey)),
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  secondDesc,
                  style: const TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ignore: non_constant_identifier_names
  Widget InvoiceDetailsWidget(
    String firstTitle,
    String firstDesc,
    String secondTitle,
    String secondDesc,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(firstTitle, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(secondTitle, style: const TextStyle(color: Colors.black)),
            ],
          ),
        ),
      ],
    );
  }

  void _takeScreenshot() async {
    try {
      final uint8List = await _screenshotController.capture();
      if (uint8List == null) return;

      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/transaksi.png');
      await file.writeAsBytes(uint8List);

      // ignore: deprecated_member_use
      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'Lihat screenshot saya!',
        subject: 'Screenshot',
      );
    } catch (e) {
      debugPrint('Gagal mengambil screenshot: $e');
    }
  }

  // ignore: non_constant_identifier_names
  void _SaveScreenshot() async {
    Widget toast = Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.0),
        color: Colors.greenAccent,
      ),
      child: const Text("Invoice Berhasil Tersimpan"),
    );

    fToast.showToast(child: toast, toastDuration: const Duration(seconds: 3));
    final uint8List = await _screenshotController.capture();
    final tempPath = (await getTemporaryDirectory()).path;
    await [Permission.storage].request();
    final time = DateTime.now()
        .toIso8601String()
        .replaceAll('.', '-')
        .replaceAll(':', '-');
    final file = File('$tempPath/image.png');
    await file.writeAsBytes(uint8List!);

    final result = await ImageGallerySaverPlus.saveImage(
      uint8List,
      name: '$time.png',
    );
    // ignore: void_checks
    return result['filePath'];
  }
}

class MyClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.lineTo(0.0, size.height);

    var firstControlPoint = Offset(25.0, size.height - 40.0);
    var firstEndPoint = Offset(45.0, size.height - 5.0);
    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );

    var secondControlPoint = Offset(65.0, size.height - 40.0);
    var secondEndPoint = Offset(85.0, size.height - 5.0);
    path.quadraticBezierTo(
      secondControlPoint.dx,
      secondControlPoint.dy,
      secondEndPoint.dx,
      secondEndPoint.dy,
    );

    var thirdControlPoint = Offset(105.0, size.height - 40.0);
    var thirdEndPoint = Offset(125.0, size.height - 5.0);
    path.quadraticBezierTo(
      thirdControlPoint.dx,
      thirdControlPoint.dy,
      thirdEndPoint.dx,
      thirdEndPoint.dy,
    );

    var fourthControlPoint = Offset(145.0, size.height - 40.0);
    var fourthEndPoint = Offset(165.0, size.height - 5.0);
    path.quadraticBezierTo(
      fourthControlPoint.dx,
      fourthControlPoint.dy,
      fourthEndPoint.dx,
      fourthEndPoint.dy,
    );

    var fifthControlPoint = Offset(185.0, size.height - 40.0);
    var fifthEndPoint = Offset(205.0, size.height - 5.0);
    path.quadraticBezierTo(
      fifthControlPoint.dx,
      fifthControlPoint.dy,
      fifthEndPoint.dx,
      fifthEndPoint.dy,
    );

    var sixthControlPoint = Offset(225.0, size.height - 40.0);
    var sixthEndPoint = Offset(245.0, size.height - 5.0);
    path.quadraticBezierTo(
      sixthControlPoint.dx,
      sixthControlPoint.dy,
      sixthEndPoint.dx,
      sixthEndPoint.dy,
    );

    var sevenControlPoint = Offset(265.0, size.height - 40.0);
    var sevenEndPoint = Offset(285.0, size.height - 5.0);
    path.quadraticBezierTo(
      sevenControlPoint.dx,
      sevenControlPoint.dy,
      sevenEndPoint.dx,
      sevenEndPoint.dy,
    );

    var eightControlPoint = Offset(305.0, size.height - 40.0);
    var eightEndPoint = Offset(325.0, size.height - 5.0);
    path.quadraticBezierTo(
      eightControlPoint.dx,
      eightControlPoint.dy,
      eightEndPoint.dx,
      eightEndPoint.dy,
    );

    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0.0);
    path.addOval(
      Rect.fromCircle(
        center: Offset(0.0, size.height / 2 + 50.0),
        radius: 20.0,
      ),
    );
    path.addOval(
      Rect.fromCircle(
        center: Offset(size.width, size.height / 2 + 50.0),
        radius: 20.0,
      ),
    );

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
