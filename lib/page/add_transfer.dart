// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tabungan/config/asset.dart';
import 'package:tabungan/controller/c_user.dart';
import 'package:tabungan/event/event_db.dart';
import 'package:tabungan/page/barcode.dart';
import 'package:tabungan/widget/info.dart';
import 'package:intl/intl.dart';

class AddTransfer extends StatefulWidget {
  const AddTransfer({super.key});

  @override
  _AddTransferState createState() => _AddTransferState();
}

class _AddTransferState extends State<AddTransfer> {
  final _formKey = GlobalKey<FormState>();
  final _controllerTarget = TextEditingController();
  final _controllerPassword = TextEditingController();
  final _controllerKet = TextEditingController();
  final _controllerNominal = TextEditingController();
  final _controllerIdTabungan = TextEditingController();
  final _controllerTanggal = TextEditingController();

  final CUser _cUser = Get.put(CUser());
  bool _isButtonActive = true;

  @override
  void initState() {
    super.initState();
    _controllerIdTabungan.text = _cUser.user.id_tabungan ?? '';
    _controllerTanggal.text =
        DateFormat("EEEE, d MMMM yyyy", "id_ID").format(DateTime.now());
  }

  @override
  void dispose() {
    _controllerTarget.dispose();
    _controllerPassword.dispose();
    _controllerKet.dispose();
    _controllerNominal.dispose();
    _controllerIdTabungan.dispose();
    _controllerTanggal.dispose();
    super.dispose();
  }

  Future<void> _submitTransfer() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isButtonActive = false);

    final message = await EventDB.addTransfer(
      _controllerIdTabungan.text,
      _controllerTarget.text,
      _controllerPassword.text,
      _controllerKet.text,
      _controllerNominal.text,
    );

    Info.snackbar(message);

    if (message.contains('Berhasil')) {
      _controllerTarget.clear();
      _controllerPassword.clear();
      _controllerKet.clear();
      _controllerNominal.clear();
    }

    setState(() => _isButtonActive = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Transfer Saldo',
            style: TextStyle(fontSize: 20, color: Colors.white)),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Asset.colorGreen, Asset.colorBlue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildDisabledField('Tanggal', _controllerTanggal),
            _buildDisabledField('ID Tabungan', _controllerIdTabungan),
            const SizedBox(height: 20),
            _buildInputField(
              label: 'ID Tujuan',
              icon: Icons.credit_card_sharp,
              controller: _controllerTarget,
              validatorMessage: 'ID Tujuan wajib diisi',
            ),
            const SizedBox(height: 20),
            _buildInputField(
              label: 'Nominal',
              icon: Icons.attach_money,
              controller: _controllerNominal,
              validatorMessage: 'Nominal wajib diisi',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            _buildInputField(
              label: 'Keterangan',
              icon: Icons.note,
              controller: _controllerKet,
              validatorMessage: 'Keterangan wajib diisi',
            ),
            const SizedBox(height: 20),
            _buildInputField(
              label: 'Password',
              icon: Icons.vpn_key,
              controller: _controllerPassword,
              validatorMessage: 'Password wajib diisi',
              obscureText: true,
            ),
            const SizedBox(height: 30),
            _buildGradientButton(
              text: "TRANSFER",
              colors: [Asset.colorGreen, Asset.colorBlue],
              onPressed: _isButtonActive ? _submitTransfer : null,
            ),
            const SizedBox(height: 10),
            _buildGradientButton(
              text: "BARCODE",
              colors: [Asset.colorBlue, Asset.colorGreen],
              onPressed: () => Get.to(() => const BarcodeTabungan()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDisabledField(String label, TextEditingController controller) {
    return TextFormField(
      controller: controller,
      enabled: false,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: Colors.white,
      ),
      style: const TextStyle(color: Colors.grey),
    );
  }

  Widget _buildInputField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    required String validatorMessage,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: (value) =>
          (value == null || value.trim().isEmpty) ? validatorMessage : null,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color.fromARGB(255, 104, 103, 103)),
        filled: true,
        fillColor: Colors.white,
        prefixIcon: Icon(icon, color: const Color.fromARGB(255, 104, 103, 103)),
      ),
      style: const TextStyle(color: Color.fromARGB(255, 104, 103, 103)),
    );
  }

  Widget _buildGradientButton({
    required String text,
    required List<Color> colors,
    required VoidCallback? onPressed,
  }) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
      ),
      child: TextButton(
        onPressed: onPressed,
        child: Text(text,
            style: const TextStyle(color: Colors.white, fontSize: 17)),
      ),
    );
  }
}
